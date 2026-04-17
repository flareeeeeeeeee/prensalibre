class User {
  final String name;
  final String email;
  final List<String> interests;
  final bool isSubscribed;

  const User({
    required this.name,
    required this.email,
    this.interests = const [],
    this.isSubscribed = false,
  });

  User copyWith({
    String? name,
    String? email,
    List<String>? interests,
    bool? isSubscribed,
  }) {
    return User(
      name: name ?? this.name,
      email: email ?? this.email,
      interests: interests ?? this.interests,
      isSubscribed: isSubscribed ?? this.isSubscribed,
    );
  }
}
