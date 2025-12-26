// // This file contains the data models for parsing JSON messages from the ElevenLabs WebSocket.

// class PingEvent {
//   final PingEventData pingEvent;

//   PingEvent({required this.pingEvent});

//   factory PingEvent.fromJson(Map<String, dynamic> json) {
//     return PingEvent(
//       pingEvent: PingEventData.fromJson(json['ping_event']),
//     );
//   }
// }

// class PingEventData {
//   final int? pingMs;
//   final String eventId;

//   PingEventData({this.pingMs, required this.eventId});

//   factory PingEventData.fromJson(Map<String, dynamic> json) {
//     return PingEventData(
//       pingMs: json['ping_ms'],
//       eventId: json['event_id'],
//     );
//   }
// }

// // ---

// class UserTranscriptEvent {
//   final UserTranscriptionEvent userTranscriptionEvent;

//   UserTranscriptEvent({required this.userTranscriptionEvent});

//   factory UserTranscriptEvent.fromJson(Map<String, dynamic> json) {
//     return UserTranscriptEvent(
//       userTranscriptionEvent:
//           UserTranscriptionEvent.fromJson(json['user_transcription_event']),
//     );
//   }
// }

// class UserTranscriptionEvent {
//   final String userTranscript;

//   UserTranscriptionEvent({required this.userTranscript});

//   factory UserTranscriptionEvent.fromJson(Map<String, dynamic> json) {
//     return UserTranscriptionEvent(
//       userTranscript: json['user_transcript'],
//     );
//   }
// }

// // ---

// class AgentResponseEvent {
//   final AgentResponseEventData agentResponseEvent;

//   AgentResponseEvent({required this.agentResponseEvent});

//   factory AgentResponseEvent.fromJson(Map<String, dynamic> json) {
//     return AgentResponseEvent(
//       agentResponseEvent:
//           AgentResponseEventData.fromJson(json['agent_response_event']),
//     );
//   }
// }

// class AgentResponseEventData {
//   final String agentResponse;

//   AgentResponseEventData({required this.agentResponse});

//   factory AgentResponseEventData.fromJson(Map<String, dynamic> json) {
//     return AgentResponseEventData(
//       agentResponse: json['agent_response'],
//     );
//   }
// }

// // ---

// class AudioResponseEvent {
//   final AudioEvent audioEvent;

//   AudioResponseEvent({required this.audioEvent});

//   factory AudioResponseEvent.fromJson(Map<String, dynamic> json) {
//     return AudioResponseEvent(
//       audioEvent: AudioEvent.fromJson(json['audio_event']),
//     );
//   }
// }

// class AudioEvent {
//   final String audioBase64;

//   AudioEvent({required this.audioBase64});

//   factory AudioEvent.fromJson(Map<String, dynamic> json) {
//     return AudioEvent(
//       audioBase64: json['audio_base_64'],
//     );
//   }
// }
