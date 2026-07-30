//
//  AudioTranscriptionResult.swift
//  
//
//  Created by Sergii Kryvoblotskyi on 02/04/2023.
//

import Foundation

public struct AudioTranscriptionResult: Codable, Equatable, Sendable {
    /// A language detected in the audio, as returned by `gpt-transcribe`.
    public struct DetectedLanguage: Codable, Equatable, Sendable {
        /// ISO language code, e.g. "en".
        public let code: String
    }

    /// The transcribed text.
    public let text: String
    /// The log probabilities of the tokens in the transcription. Only returned with the models `gpt-4o-transcribe` and `gpt-4o-mini-transcribe` if `logprobs` is added to the `include` array.
    public let logprobs: Components.Schemas.CreateTranscriptionResponseJson.LogprobsPayload?
    /// The languages detected in the audio. Returned by `gpt-transcribe`. An empty array indicates that no language could be reliably detected.
    public let languages: [DetectedLanguage]?

    init(
        text: String,
        logprobs: Components.Schemas.CreateTranscriptionResponseJson.LogprobsPayload? = nil,
        languages: [DetectedLanguage]? = nil
    ) {
        self.text = text
        self.logprobs = logprobs
        self.languages = languages
    }
}
