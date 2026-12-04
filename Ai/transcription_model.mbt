// Typed builders for `effect/ai/TranscriptionModel` (`TranscribeOptions`,
// `ProviderResponse`, `TranscriptionModelOptionsHandle`).
// - **Overlay**: builder-values — generated `TranscribeOptions`, `ProviderResponse`, and `TranscriptionModelOptionsHandle` are opaque JS option/response bags; these constructors let MoonBit callers build them directly without raw JS handles.

///|
extern "js" fn ffi_transcribe_options_bytes(
  media_type : String,
  data : Bytes,
  file_name : String?,
  language : String?,
) -> @ffi.Js =
  #| (mediaType, data, fileName, language) => {
  #|   const audio = { mediaType, data };
  #|   if (fileName !== undefined) audio.fileName = fileName;
  #|   const opts = { audio };
  #|   if (language !== undefined) opts.language = language;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_transcribe_options_str(
  media_type : String,
  data : String,
  file_name : String?,
  language : String?,
) -> @ffi.Js =
  #| (mediaType, data, fileName, language) => {
  #|   const audio = { mediaType, data };
  #|   if (fileName !== undefined) audio.fileName = fileName;
  #|   const opts = { audio };
  #|   if (language !== undefined) opts.language = language;
  #|   return opts;
  #| }

///|
extern "js" fn ffi_transcription_provider_response(
  text : String,
  language : String?,
  duration : @ffi.Js,
) -> @ffi.Js =
  #| (text, language, duration) => {
  #|   const res = { text };
  #|   if (language !== undefined) res.language = language;
  #|   if (duration !== undefined) res.duration = duration;
  #|   return res;
  #| }

///|
extern "js" fn ffi_transcription_buffered_options(
  audio : @ffi.Js,
  encoding : String,
  sample_rate : Int32,
  channels : Int32,
  max_duration : @ffi.Js,
  strategy : String,
  schedule : @ffi.Js,
  language : String?,
) -> @ffi.Js =
  #| (audio, encoding, sampleRate, channels, maxDuration, strategy, schedule, language) => {
  #|   const opts = {
  #|     audio,
  #|     format: { encoding, sampleRate, channels },
  #|     maxDuration,
  #|     strategy,
  #|     schedule,
  #|   };
  #|   if (language !== undefined) opts.language = language;
  #|   return opts;
  #| }

///|
/// Build `TranscribeOptions` from raw audio bytes (`TranscriptionModel.TranscribeOptions`).
///
/// - **Extension**: Typed option builder for `effect/ai/TranscriptionModel.TranscribeOptions`.
pub fn TranscribeOptions::make(
  media_type~ : String,
  data~ : Bytes,
  file_name? : String,
  language? : String,
) -> TranscribeOptions {
  ffi_transcribe_options_bytes(media_type, data, file_name, language).cast()
}

///|
/// Build `TranscribeOptions` from a base64-encoded audio string (`TranscriptionModel.TranscribeOptions`).
///
/// - **Extension**: Typed option builder for `effect/ai/TranscriptionModel.TranscribeOptions`.
pub fn TranscribeOptions::from_base64(
  media_type~ : String,
  data~ : String,
  file_name? : String,
  language? : String,
) -> TranscribeOptions {
  ffi_transcribe_options_str(media_type, data, file_name, language).cast()
}

///|
/// Build a `ProviderResponse` for implementing a `TranscriptionModel` provider
/// (`TranscriptionModel.ProviderResponse`).
///
/// - **Extension**: Typed response builder for `effect/ai/TranscriptionModel.ProviderResponse`.
pub fn ProviderResponse::make(
  text~ : String,
  language? : String,
  duration? : @Effect.Duration,
) -> ProviderResponse {
  ffi_transcription_provider_response(
    text,
    language,
    match duration {
      Some(d) => @ffi.js(d)
      None => @ffi.ffi_undefined()
    },
  ).cast()
}

///|
/// Build options for `transcription_model_transcribe_live_buffered`.
/// `encoding` is `"pcm16"`, `"mulaw"`, or `"alaw"`; `strategy` is `"sliding"` or `"error"`.
///
/// - **Extension**: Typed option builder for `effect/ai/TranscriptionModel.transcribeLiveBuffered`.
pub fn[E, R, Out, E2, R2] TranscriptionModelOptionsHandle::buffered(
  audio~ : @Stream.Stream[Bytes, E, R],
  encoding~ : String,
  sample_rate~ : Int32,
  channels~ : Int32,
  max_duration~ : @Effect.Duration,
  strategy~ : String,
  schedule~ : @Schedule.Schedule[Out, AiError, E2, R2],
  language? : String,
) -> TranscriptionModelOptionsHandle {
  ffi_transcription_buffered_options(
    @ffi.js(audio),
    encoding,
    sample_rate,
    channels,
    @ffi.js(max_duration),
    strategy,
    @ffi.js(schedule),
    language,
  ).cast()
}
