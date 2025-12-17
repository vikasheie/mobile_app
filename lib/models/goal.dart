// Model class for goal items
class Goal {
  final String id;
  final String title;
  final String subtitle;
  final String iconName;
  final bool isCompleted;

  Goal({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.iconName,
    this.isCompleted = false,
  });

  Goal copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? iconName,
    bool? isCompleted,
  }) {
    return Goal(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      iconName: iconName ?? this.iconName,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
