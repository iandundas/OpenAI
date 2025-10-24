//
//  AudioTranscriptionResult.swift
//  
//
//  Created by Sergii Kryvoblotskyi on 02/04/2023.
//

import Foundation

public struct AudioTranscriptionResult: Codable, Equatable {

    /// The transcribed text.
    public let text: String
    public let language: String?
    /// The duration in seconds. Not present in diarized_json responses.
    public let duration: Double?
    public let segments: [AudioTranscriptionSegment]?
    public let words: [AudioTranscriptionWord]?
}

public struct AudioTranscriptionSegment: Codable, Equatable {

    /// The transcribed text.
    public let text: String
    public let start: Double
    public let end: Double
    /// The speaker label (e.g., "A", "B", "C"). Only present when using diarization models.
    public let speaker: String?
}

public struct AudioTranscriptionWord: Codable, Equatable {

    /// The transcribed text.
    public let word: String
    public let start: Double
    public let end: Double
}
