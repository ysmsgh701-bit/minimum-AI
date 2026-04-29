class UserProfile {
  final int householdSize;

  UserProfile({required this.householdSize});

  Map<String, dynamic> toJson() => {
    'householdSize': householdSize,
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    householdSize: json['householdSize'] ?? 1,
  );
}
