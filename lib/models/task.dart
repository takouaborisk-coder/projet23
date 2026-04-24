class Task {
  String title;
  String subtitle;
  bool isDone;

  Task({
    required this.title,
    required this.subtitle,
    this.isDone = false,
  });
}