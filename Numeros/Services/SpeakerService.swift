//
//  SpeakerService.swift
//  Numeros
//
//  Created by Michael Scott on 04/11/2025.
//

import Foundation
import AVFoundation

/// Speaks Portuguese text with a pt-PT voice.
@Observable final class SpeakerService {
    static let identifier = "pt-PT"
    static let shared = SpeakerService()

    @ObservationIgnored private let synth = AVSpeechSynthesizer()
    @ObservationIgnored private let voice: AVSpeechSynthesisVoice?

    // TODO: We should really make it possible to select the voice in settings.

    init() {
        let voices = AVSpeechSynthesisVoice.speechVoices()
        let portugueseVoices = voices.filter { $0.language == Self.identifier && $0.gender == .male }
        // Fall back to any pt-PT voice; a nil voice would read the Portuguese text in the device's language.
        voice = portugueseVoices.first ?? AVSpeechSynthesisVoice(language: Self.identifier)
    }

    // TODO: We would also like to know if it is worth speaking, i.e. whether the device is in silent mode.

    /// Speaks the text, queuing each "e …" clause as its own utterance so there's a short pause before it.
    func speak(_ text: String) {
        // Split on the whole word " e " so words that start with "e" (e.g. "euros") stay intact.
        let phrases = text.components(separatedBy: " e ")
        for (index, phrase) in phrases.enumerated() {
            let utterance = AVSpeechUtterance(string: index == 0 ? phrase : "e " + phrase)
            utterance.voice = voice
            synth.speak(utterance)
        }
    }
}
