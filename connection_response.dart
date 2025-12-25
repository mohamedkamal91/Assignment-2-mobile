class ConnectionResponse {
  final int userId;
  final String userIdentifier; // Renamed from username
  final String emailAddress; // Renamed from email
  final String fullName; // Combination of first and last name
  final String token; // Renamed from accessToken

  ConnectionResponse({
    required this.userId,
    required this.userIdentifier,
    required this.emailAddress,
    required this.fullName,
    required this.token,
  });

  factory ConnectionResponse.fromMap(Map<String, dynamic> map) {
    return ConnectionResponse(
      userId: map['id'],
      userIdentifier: map['username'],
      emailAddress: map['email'],
      fullName: '${map['firstName']} ${map['lastName']}',
      token: map['accessToken'],
    );
  }
}
