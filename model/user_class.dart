class UserClass {
  final int userId;
  final String title;
  final String body;

  UserClass({required this.userId, required this.title, required this.body});

  factory UserClass.fromJson(Map<String, dynamic> json) {
    return UserClass(
      userId: json['userId'],
      title: json['title'],
      body: json['body'],
    );
  }
}
