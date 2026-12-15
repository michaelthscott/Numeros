//
//  SpeechService.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation
import AVFoundation
import Speech

// TODO: Split this into ListenerService and SpeakerService.

@Observable final class SpeechService: NSObject {
    private static let identifier = "pt-PT"
    static let shared = SpeechService()

    private let synth = AVSpeechSynthesizer()
    private let voice: AVSpeechSynthesisVoice?

    private let audioEngine = AVAudioEngine()
    private let speechRecognizer = SFSpeechRecognizer(locale: Locale(identifier: SpeechService.identifier))
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private let reportPartialResults = true
    
    /// Stored (not computed) so SwiftUI is notified when the status changes after a permission prompt.
    private(set) var authorizationStatus = SFSpeechRecognizer.authorizationStatus()

    var isSpeechRecognitionAuthorized: Bool {
        authorizationStatus == .authorized
    }

    /// The listener can be used, or the user can still be asked for permission.
    var canListen: Bool {
        authorizationStatus == .authorized || authorizationStatus == .notDetermined
    }

    var isListening = false
    var formattedString = ""

    // TODO: We should really make it possible to select the voice in settings.
    
    override init() {
        let voices = AVSpeechSynthesisVoice.speechVoices()
        let portugueseVoices = voices.filter() { $0.language == SpeechService.identifier && $0.gender == .male}
        // Fall back to any pt-PT voice; a nil voice would read the Portuguese text in the device's language.
        voice = portugueseVoices.first ?? AVSpeechSynthesisVoice(language: SpeechService.identifier)
        super.init()
        speechRecognizer?.delegate = self
    }

    // TODO: Do we need to manage the audio session here?
    // TODO: We would also like to know if it is worth speaking, i.e. whether the device is in silent mode.
    
    func speak(_ text: String) {
        // Split on the whole word " e " so words that start with "e" (e.g. "euros") stay intact.
        var phrases = text.components(separatedBy: " e ")
        let firstPhrase = phrases.removeFirst()
        let firstUtterance = AVSpeechUtterance(string: firstPhrase)
        if let voice = voice {
            firstUtterance.voice = voice
        }
        synth.speak(firstUtterance)
        for phrase in phrases {
            let utterance = AVSpeechUtterance(string: "e " + phrase)
            if let voice = voice {
                utterance.voice = voice
            }
            synth.speak(utterance)
        }
    }

    /// Asks for speech recognition permission, then starts listening if it was granted.
    /// Requires NSSpeechRecognitionUsageDescription and NSMicrophoneUsageDescription in Info.plist.
    private func requestAuthorizationAndListen() {
        SFSpeechRecognizer.requestAuthorization { authStatus in
            Task { @MainActor in
                SFSpeechRecognizer.reportAuthorizationStatus(authStatus)
                self.authorizationStatus = authStatus
                if authStatus == .authorized {
                    self.startListening()
                }
            }
        }
    }
    
    private func activateAudioSession() -> Bool {
        guard isSpeechRecognitionAuthorized else { return false }
        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setCategory(.record, mode: .measurement, options: .duckOthers)
            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
            return true
        } catch let error {
            print("There was a problem activating the audio session: \(error.localizedDescription)")
            return false
        }
    }
    
    private func deactivateAudioSession() {
        let audioSession = AVAudioSession.sharedInstance()
        do {
            try audioSession.setActive(false, options: .notifyOthersOnDeactivation)
        } catch let error {
            print("There was a problem deactivating the audio session: \(error.localizedDescription)")
        }
    }
    
    private func connectToMicrophone() -> Bool {
        guard isSpeechRecognitionAuthorized else { return false }
        guard let recognitionRequest = recognitionRequest else {
            return false
        }

        let inputNode = audioEngine.inputNode
        let recordingFormat = inputNode.outputFormat(forBus: 0)
        do {
            // The tap delivers a read-only buffer; the speech request needs an AVAudioPCMBuffer, so copy it.
            try inputNode.installAudioTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { buffer, when in
                recognitionRequest.append(AVAudioPCMBuffer(copying: buffer))
            }
            audioEngine.prepare()
            try audioEngine.start()
            return true
        } catch let error {
            print("There was a problem connecting to the microphone: \(error.localizedDescription)")
            return false
        }
    }
    
    private func disconnectFromMicrophone() {
        audioEngine.stop()
        audioEngine.inputNode.removeTap(onBus: 0)
    }
    
    func startListening() {
        if authorizationStatus == .notDetermined {
            requestAuthorizationAndListen()
            return
        }
        guard isSpeechRecognitionAuthorized, let speechRecognizer = speechRecognizer, speechRecognizer.isAvailable else {
            print("Speech recognition is not available")
            return
        }

//        speechRecognizer.delegate = self
        formattedString = ""
        stopListening()

        guard activateAudioSession() else {
            print("Failed to activate audio session")
            return
        }

        recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
        guard let recognitionRequest = recognitionRequest else {
            print("Failed to get recognition request")
            return
        }

        recognitionRequest.shouldReportPartialResults = reportPartialResults

        if #available(iOS 13, *), speechRecognizer.supportsOnDeviceRecognition {
            recognitionRequest.requiresOnDeviceRecognition = true
        }

        guard connectToMicrophone() else {
            print("Failed to connect to microphone")
            return
        }

        recognitionTask = speechRecognizer.recognitionTask(with: recognitionRequest, delegate: self)
        guard let recognitionTask = recognitionTask else {
            print("Failed to get recognition task")
            return
        }

        isListening = recognitionTask.state.isListening
    }
    
    func stopListening() {
        recognitionTask?.finish()
        recognitionTask = nil
        recognitionRequest?.endAudio()
        recognitionRequest = nil
        disconnectFromMicrophone()
        deactivateAudioSession()
        isListening = false
    }
}

// MARK: SFSpeechRecognitionTaskDelegate

extension SpeechService: SFSpeechRecognitionTaskDelegate {
    func speechRecognitionDidDetectSpeech(_ task: SFSpeechRecognitionTask) {
        isListening = task.state.isListening
    }
    
    func speechRecognitionTask(_ task: SFSpeechRecognitionTask, didHypothesizeTranscription transcription: SFTranscription) {
        if reportPartialResults {
            formattedString = transcription.formattedString
        }
        isListening = task.state.isListening
    }
    
    func speechRecognitionTask(_ task: SFSpeechRecognitionTask, didFinishRecognition recognitionResult: SFSpeechRecognitionResult) {
        formattedString = recognitionResult.bestTranscription.formattedString
        isListening = task.state.isListening
    }

    func speechRecognitionTaskFinishedReadingAudio(_ task: SFSpeechRecognitionTask) {
        isListening = task.state.isListening
    }
    
    func speechRecognitionTaskWasCancelled(_ task: SFSpeechRecognitionTask) {
        isListening = task.state.isListening
    }
    
    func speechRecognitionTask(_ task: SFSpeechRecognitionTask, didFinishSuccessfully successfully: Bool) {
        isListening = task.state.isListening
    }
}

extension SFSpeechRecognizer {
    class func reportAuthorizationStatus(_ authStatus: SFSpeechRecognizerAuthorizationStatus) {
        switch authStatus {
        case .authorized:
            print("Speech recognition authorized")
        case .denied:
            print("Speech recognition denied")
        case .restricted:
            print("Speech recognition is not available on this device")
        case .notDetermined:
            print("Speech recognition status not determined")
        @unknown default:
            print("Speech recognition status unknown")
       }
    }
}

// MARK: SFSpeechRecognitionTaskState

extension SFSpeechRecognitionTaskState: @retroactive CustomStringConvertible {
    var isListening: Bool {
        switch self {
        case .canceling:
            return false
        case .completed:
            return false
        case .finishing:
            return true
        case .running:
            return true
        case .starting:
            return true
        @unknown default:
            return false
        }
    }
    
    public var description: String {
        switch self {
        case .canceling:
            return "canceling"
        case .completed:
            return "completed"
        case .finishing:
            return "finishing"
        case .running:
            return "running"
        case .starting:
            return "starting"
        @unknown default:
            return "unknown"
        }
    }
}

// MARK: SFSpeechRecognizerDelegate

extension SpeechService: SFSpeechRecognizerDelegate {
    func speechRecognizer(_ speechRecognizer: SFSpeechRecognizer, availabilityDidChange available: Bool) {
        print("Speech recognition availability changed to: \(available)")
        if !available {
            stopListening()
        }
    }
}
