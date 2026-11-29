class UserProfile {
  const UserProfile({
    required this.id,
    required this.displayName,
    this.bio,
    this.avatarUrl,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String displayName;
  final String? bio;
  final String? avatarUrl;
  final DateTime? createdAt;
  final DateTime? updatedAt;
}
