//
//  AudioTranscriptionVerboseAliases.swift
//  OpenAI
//
//  Created by Ian Dundas on 30/07/2026.
//

import Foundation

/// Segment of the verbose transcription response (`response_format: verbose_json`).
public typealias AudioTranscriptionVerboseSegment = Components.Schemas.TranscriptionSegment

/// Word timing of the verbose transcription response (`timestamp_granularities[]: word`).
public typealias AudioTranscriptionVerboseWord = Components.Schemas.TranscriptionWord
