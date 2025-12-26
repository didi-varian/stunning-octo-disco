// import 'dart:async';
// import 'dart:convert';
// import 'dart:typed_data';
// import 'package:cloud_functions/cloud_functions.dart';
// import 'package:record/record.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:http/http.dart' as http;

// class AudioCaptureService {
//   final AudioRecorder _audioRecorder = AudioRecorder();
//   StreamSubscription<List<int>>? _audioStreamSubscription;
//   final List<int> _audioChunks = [];

//   bool get isRecording => _audioStreamSubscription != null;

//   Future<void> start() async {
//     if (isRecording) return;

//     // Request microphone permission
//     final status = await Permission.microphone.request();
//     if (status != PermissionStatus.granted) {
//       throw Exception('Microphone permission not granted');
//     }

//     // Define the recording configuration
//     const config = RecordConfig(
//       encoder: AudioEncoder.pcm16bits, // Get raw PCM audio
//       sampleRate: 16000, // Match your server's sample rate
//       numChannels: 1,
//       // The key feature to enable echo cancellation
//       echoCancel: true, // parameter for echo cancellation
//       noiseSuppress: true, // parameter for noise suppression
//     );

//     // Start the audio stream
//     final audioStream = await _audioRecorder.startStream(config);
//     _audioChunks.clear();

//     _audioStreamSubscription = audioStream.listen((data) {
//       // Add the raw audio data to our buffer
//       _audioChunks.addAll(data);
//     });
//   }

//   Future<void> stop() async {
//     await _audioStreamSubscription?.cancel();
//     await _audioRecorder.stop();
//     _audioStreamSubscription = null;
//   }

//   // In lib/custom_code/audio_capture_service.dart

//   Future<void> sendAudioToServer() async {
//     if (_audioChunks.isEmpty) {
//       print("No audio to send.");
//       return;
//     }

//     print("Sending ${_audioChunks.length} bytes to Firebase Function...");

//     try {
//       // 1. Get a reference to the function by its name
//       final callable =
//           FirebaseFunctions.instance.httpsCallable('voiceAssistant');

//       // 2. Call the function with the audio data
//       // The SDK handles encoding the bytes correctly
//       final HttpsCallableResult result =
//           await callable.call<Map<String, dynamic>>(
//         Uint8List.fromList(_audioChunks),
//       );

//       // 3. The 'result.data' is already a decoded Map
//       final Map<String, dynamic> jsonResponse = result.data;
//       final String transcription = jsonResponse['transcription'];
//       final String aiReply = jsonResponse['aiReply'];

//       print('✅ Success!');
//       print('🗣️ Transcription: "$transcription"');
//       print('🤖 AI Reply: "$aiReply"');
//     } on FirebaseFunctionsException catch (e) {
//       print('❌ Firebase Functions Error: ${e.code} - ${e.message}');
//     } catch (e) {
//       print("An unknown error occurred: $e");
//     } finally {
//       _audioChunks.clear();
//     }
//   }

//   void dispose() {
//     _audioStreamSubscription?.cancel();
//     _audioRecorder.dispose();
//   }
// }
