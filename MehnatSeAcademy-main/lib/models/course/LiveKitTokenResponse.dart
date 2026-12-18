class LiveKitTokenResponse {
  final bool success;
  final String message;
  final String token;
  final String livekitUrl;
  final String roomName;
  final LiveKitUser? user;
  final int expiresAt;

  LiveKitTokenResponse({
    required this.success,
    required this.message,
    required this.token,
    required this.livekitUrl,
    required this.roomName,
    required this.user,
    required this.expiresAt,
  });

  factory LiveKitTokenResponse.fromJson(
      Map<String, dynamic> json,
      ) {
    return LiveKitTokenResponse(
      success: json['success'] == true,
      message: json['message'] ?? '',
      token: json['token'] ?? '',
      livekitUrl: json['livekit_url'] ?? '',
      roomName: json['room_name'] ?? '',
      user: json['user'] != null
          ? LiveKitUser.fromJson(json['user'])
          : null,
      expiresAt: json['expires_at'] ?? 0,
    );
  }
}

class LiveKitUser {
  final int id;
  final String name;
  final String email;

  LiveKitUser({
    required this.id,
    required this.name,
    required this.email,
  });

  factory LiveKitUser.fromJson(
      Map<String, dynamic> json,
      ) {
    return LiveKitUser(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
    );
  }
}