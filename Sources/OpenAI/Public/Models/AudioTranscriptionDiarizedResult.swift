//
//  AudioTranscriptionDiarizedResult.swift
//  OpenAI
//
//  Created by Ian Dundas on 30/07/2026.
//

import Foundation

/// Diarized transcription response (`response_format: diarized_json`), including the combined
/// transcript and speaker-segment annotations. Supported by `gpt-4o-transcribe-diarize`.
public typealias AudioTranscriptionDiarizedResult = Components.Schemas.CreateTranscriptionResponseDiarizedJson
