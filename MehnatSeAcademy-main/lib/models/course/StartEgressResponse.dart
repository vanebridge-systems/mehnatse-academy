
class StartEgressResponse {
  final bool success;
  final String message;
  final String? egressId;
  final String? roomName;
  final String? status;
  final String? recordingPath;
  final String? livekitError;
  final int? httpCode;
  final Map<String, dynamic>? livekitResponse;

  StartEgressResponse({
    required this.success,
    required this.message,
    this.egressId,
    this.roomName,
    this.status,
    this.recordingPath,
    this.livekitError,
    this.httpCode,
    this.livekitResponse,
  });

  factory StartEgressResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return StartEgressResponse(
      success: json['success'] == true,
      message: json['message']?.toString() ?? '',
      egressId: json['egress_id']?.toString(),
      roomName: json['room_name']?.toString(),
      status: json['status']?.toString(),
      recordingPath: json['recording_path']?.toString(),
      livekitError: json['livekit_error']?.toString(),
      httpCode: int.tryParse(
        json['http_code']?.toString() ?? '',
      ),
      livekitResponse:
      json['livekit_response'] is Map<String, dynamic>
          ? json['livekit_response']
          : null,
    );
  }
}
