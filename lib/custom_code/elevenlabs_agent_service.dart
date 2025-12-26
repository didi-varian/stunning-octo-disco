// import 'dart:collection' show Queue;
// import 'dart:io';
// import 'dart:convert';
// import 'dart:typed_data'; // *** NEW: Required for WAV header logic ***
// import 'dart:async';
// import 'package:cloud_functions/cloud_functions.dart' show FirebaseFunctions;
// import 'package:http/http.dart' as http;
// import 'package:audioplayers/audioplayers.dart';
// import 'package:path_provider/path_provider.dart';
// import './websocket_events.dart';

// class ElevenLabsAgentService {
//   WebSocket? _webSocket;
//   String? _agentId;
//   String? _apiKey;
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   final Queue<String> _audioQueue = Queue<String>();
//   bool _isPlaying = false;
//   bool _isConnected = false;

//   // Event streams for UI updates
//   final StreamController<String> _userTranscriptController =
//       StreamController<String>.broadcast();
//   final StreamController<String> _agentResponseController =
//       StreamController<String>.broadcast();
//   final StreamController<bool> _connectionController =
//       StreamController<bool>.broadcast();

//   // Connection status
//   bool get isConnected => _isConnected;

//   // Event streams
//   Stream<String> get userTranscriptStream => _userTranscriptController.stream;
//   Stream<String> get agentResponseStream => _agentResponseController.stream;
//   Stream<bool> get connectionStream => _connectionController.stream;

//   // *** NEW: Method to configure the audio player for earpiece playback ***
//   // Future<void> _setupAudioPlayerForCall() async {
//   //   await _audioPlayer.setReleaseMode(ReleaseMode.stop);
//   //   await _audioPlayer.setAudioContext(
//   //     AudioContext(
//   //       // --- iOS Configuration ---
//   //       iOS: AudioContextIOS(
//   //         // Tells iOS this is for two-way voice communication
//   //         category: AVAudioSessionCategory.playAndRecord,
//   //         options: const {
//   //           AVAudioSessionOptions.allowBluetooth,
//   //           AVAudioSessionOptions.allowBluetoothA2DP,
//   //         },
//   //       ),
//   //       // --- Android Configuration ---
//   //       android: const AudioContextAndroid(
//   //         // This is the key to routing audio to the earpiece
//   //         isSpeakerphoneOn: false,
//   //         // Keeps the CPU awake during playback
//   //         stayAwake: true,
//   //         // Describes the audio as speech
//   //         contentType: AndroidContentType.speech,
//   //         // Describes the audio's purpose as voice communication
//   //         usageType: AndroidUsageType.voiceCommunication,
//   //         // Manages audio focus during the call
//   //         audioFocus: AndroidAudioFocus.gain,
//   //       ),
//   //     ),
//   //   );
//   // }

//   Future<void> connectToPrivateAgent() async {
//     try {
//       print('Starting connection to private agent...');

//       // await _setupAudioPlayerForCall();

//       // handlerMessages.call('Connecting to ElevenLabs agent...');
//       await _fetchCredentials();
//       final signedUrl = await _getSignedUrl();

//       _webSocket = await WebSocket.connect(signedUrl);
//       _isConnected = true;
//       _connectionController.add(true);

//       _webSocket!.listen(
//         _handleMessage,
//         onError: _handleError,
//         onDone: _onDone,
//       );

//       _sendMessage({
//         'type': 'conversation_initiation_client_data',
//         'conversation_config_override': {}
//       });

//       print('Successfully connected to ElevenLabs agent');
//       // handlerMessages.call('Successfully connected to ElevenLabs agent');
//     } catch (e) {
//       print('Failed to connect to private agent: $e');
//       // handlerMessages.call('Failed to connect to private agent: $e');
//       _isConnected = false;
//       _connectionController.add(false);
//       rethrow;
//     }
//   }

//   Future<void> _fetchCredentials() async {
//     try {
//       // handlerMessages.call('Fetching credentials...');
//       // Call Cloud Function to get Agent ID
//       // handlerMessages.call('Fetching agent ID...');
//       final resultAgentId =
//           await FirebaseFunctions.instanceFor(region: 'asia-northeast1')
//               .httpsCallable('getAgentId')
//               .call({});
//       _agentId = resultAgentId.data as String?;
//       // Call Cloud Function to get API Key
//       // handlerMessages.call('Fetching API key...');
//       final resultApiKey =
//           await FirebaseFunctions.instanceFor(region: 'asia-northeast1')
//               .httpsCallable('getElevenlabApi')
//               .call({});
//       _apiKey = resultApiKey.data as String?;
//       // handlerMessages.call('Successfully fetched credentials');
//     } catch (e) {
//       print('Error fetching credentials: $e');
//       // handlerMessages.call('Error fetching credentials: $e');
//       rethrow;
//     }
//   }

//   Future<String> _getSignedUrl() async {
//     if (_agentId == null || _apiKey == null) {
//       throw Exception('Credentials not available');
//     }

//     try {
//       // handlerMessages.call('Getting signed URL...');
//       final response = await http.get(
//         Uri.parse(
//             'https://api.elevenlabs.io/v1/convai/conversation/get-signed-url?agent_id=$_agentId'),
//         headers: {
//           'xi-api-key': _apiKey!,
//         },
//       );

//       if (response.statusCode != 200) {
//         throw Exception(
//             'Failed to get signed URL: ${response.statusCode} - ${response.body}');
//       }

//       final data = jsonDecode(response.body);
//       // handlerMessages.call('Successfully got signed URL');
//       return data['signed_url'];
//     } catch (e) {
//       print('Error getting signed URL: $e');
//       rethrow;
//     }
//   }

//   void _handleMessage(
//     dynamic message,
//   ) {
//     try {
//       final data = jsonDecode(message);

//       switch (data['type']) {
//         case 'ping':
//           final pingEvent = PingEvent.fromJson(data);
//           _handlePing(pingEvent);
//           break;

//         case 'user_transcript':
//           final userEvent = UserTranscriptEvent.fromJson(data);
//           final transcript = userEvent.userTranscriptionEvent.userTranscript;
//           _userTranscriptController.add(transcript);
//           // handlerMessages.call('Successfully received user transcript: $transcript');
//           break;

//         case 'agent_response':
//           final agentEvent = AgentResponseEvent.fromJson(data);
//           final response = agentEvent.agentResponseEvent.agentResponse;
//           _agentResponseController.add(response);
//           // handlerMessages.call('Successfully received agent response: $response');
//           break;

//         case 'audio':
//           final audioEvent = AudioResponseEvent.fromJson(data);
//           // handlerMessages.call('Play audio');
//           _playAudio(audioEvent.audioEvent.audioBase64);
//           break;

//         case 'conversation_initiation_metadata':
//           print(
//               'Conversation started with agent: ${data['conversation_initiation_metadata_event']['agent_id']}');
//           break;

//         default:
//           print('Received message type: ${data['type']}');
//       }
//     } catch (e) {
//       print('Error handling message: $e');
//     }
//   }

//   void _handlePing(PingEvent pingEvent) {
//     final delay = pingEvent.pingEvent.pingMs ?? 0;

//     if (delay > 0) {
//       Future.delayed(Duration(milliseconds: delay), () {
//         _sendMessage({
//           'type': 'pong',
//           'event_id': pingEvent.pingEvent.eventId,
//         });
//       });
//     } else {
//       _sendMessage({
//         'type': 'pong',
//         'event_id': pingEvent.pingEvent.eventId,
//       });
//     }
//   }

//   void _handleError(
//     error,
//   ) {
//     print('WebSocket error: $error');
//     _isConnected = false;
//     _connectionController.add(false);
//     // handlerMessages.call('WebSocket error: $error');
//   }

//   void _onDone() {
//     print('WebSocket connection closed');
//     _isConnected = false;
//     _connectionController.add(false);
//     // handlerMessages.call('WebSocket connection closed');
//   }

//   void _sendMessage(Map<String, dynamic> message) {
//     if (_webSocket != null && _webSocket!.readyState == WebSocket.open) {
//       _webSocket!.add(jsonEncode(message));
//     }
//   }

//   Future<void> _playAudio(String base64Audio) async {
//     _audioQueue.add(base64Audio);
//     if (!_isPlaying) {
//       _processAudioQueue();
//     }
//   }

//   // *** MODIFIED: This entire function is updated to handle raw PCM data by adding a WAV header ***
//   Future<void> _processAudioQueue() async {
//     if (_audioQueue.isEmpty) {
//       _isPlaying = false;
//       return;
//     }

//     _isPlaying = true;
//     final base64Audio = _audioQueue.removeFirst();

//     try {
//       // Decode the raw audio data (PCM)
//       Uint8List pcmBytes = base64Decode(base64Audio);

//       // If the data is empty, skip to the next chunk
//       if (pcmBytes.isEmpty) {
//         _processAudioQueue();
//         return;
//       }

//       // Add a WAV header to the raw PCM data to make it a playable file
//       final wavBytes = _addWavHeader(pcmBytes);

//       // Get temporary directory
//       final tempDir = await getTemporaryDirectory();
//       // Save as .wav now, not .mp3
//       final audioFile = File(
//           '${tempDir.path}/temp_audio_${DateTime.now().millisecondsSinceEpoch}.wav');

//       // Write the complete WAV data to the file
//       await audioFile.writeAsBytes(wavBytes);

//       // Play the valid .wav file
//       await _audioPlayer.play(DeviceFileSource(audioFile.path));

//       // Wait for playback to complete
//       await _audioPlayer.onPlayerComplete.first;

//       // Clean up the temporary file
//       audioFile
//           .delete()
//           .catchError((e) => print('Error deleting temp file: $e'));

//       // Process the next audio chunk in the queue
//       _processAudioQueue();
//     } catch (e) {
//       print('Error playing audio: $e');
//       _processAudioQueue(); // Continue with the next chunk even if the current one fails
//     }
//   }

//   // *** NEW: Helper function to add a WAV file header to raw PCM audio data ***
//   Uint8List _addWavHeader(Uint8List pcmBytes) {
//     // These parameters must match the audio format from ElevenLabs
//     const int sampleRate = 16000;
//     const int numChannels = 1;
//     const int bitDepth = 16; // 16-bit audio

//     final int byteRate = (sampleRate * numChannels * bitDepth) ~/ 8;
//     final int blockAlign = (numChannels * bitDepth) ~/ 8;
//     final int pcmSize = pcmBytes.length;
//     final int totalSize = pcmSize + 36;

//     final header = ByteData(44);

//     // RIFF chunk
//     header.setUint8(0, 0x52); // 'R'
//     header.setUint8(1, 0x49); // 'I'
//     header.setUint8(2, 0x46); // 'F'
//     header.setUint8(3, 0x46); // 'F'
//     header.setUint32(4, totalSize, Endian.little);
//     header.setUint8(8, 0x57); // 'W'
//     header.setUint8(9, 0x41); // 'A'
//     header.setUint8(10, 0x56); // 'V'
//     header.setUint8(11, 0x45); // 'E'

//     // fmt chunk
//     header.setUint8(12, 0x66); // 'f'
//     header.setUint8(13, 0x6D); // 'm'
//     header.setUint8(14, 0x74); // 't'
//     header.setUint8(15, 0x20); // ' '
//     header.setUint32(16, 16, Endian.little); // Sub-chunk size
//     header.setUint16(20, 1, Endian.little); // Audio format (1 for PCM)
//     header.setUint16(22, numChannels, Endian.little);
//     header.setUint32(24, sampleRate, Endian.little);
//     header.setUint32(28, byteRate, Endian.little);
//     header.setUint16(32, blockAlign, Endian.little);
//     header.setUint16(34, bitDepth, Endian.little);

//     // data chunk
//     header.setUint8(36, 0x64); // 'd'
//     header.setUint8(37, 0x61); // 'a'
//     header.setUint8(38, 0x74); // 't'
//     header.setUint8(39, 0x61); // 'a'
//     header.setUint32(40, pcmSize, Endian.little);

//     // Concatenate header and PCM data
//     final wavBytes = BytesBuilder();
//     wavBytes.add(header.buffer.asUint8List());
//     wavBytes.add(pcmBytes);

//     return wavBytes.toBytes();
//   }

//   void sendAudio(Uint8List audioData) {
//     final base64Audio = base64Encode(audioData);
//     _sendMessage({
//       'user_audio_chunk': base64Audio,
//     });
//   }

//   void sendContextualUpdate(String text) {
//     _sendMessage({
//       'type': 'contextual_update',
//       'text': text,
//     });
//   }

//   void endConversation() {
//     _webSocket?.close();
//     _webSocket = null;
//     _agentId = null;
//     _apiKey = null;
//     _isConnected = false;
//     _connectionController.add(false);
//     _audioQueue.clear();
//     _isPlaying = false;
//   }

//   void dispose() {
//     endConversation();
//     _audioPlayer.dispose();
//     _userTranscriptController.close();
//     _agentResponseController.close();
//     _connectionController.close();
//   }
// }
