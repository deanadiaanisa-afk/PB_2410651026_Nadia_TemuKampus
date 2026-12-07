class TaskItem {
  final int id;
  final String title;
  final String description;

  TaskItem({
    required this.id,
    required this.title,
    required this.description,
  });

  factory TaskItem.fromJson(Map<String, dynamic> json) {
    String descriptionText = '';

    if (json.containsKey('description')) {
      descriptionText = json['description']?.toString() ?? '';
    } else if (json.containsKey('completed')) {
      descriptionText = json['completed'] == true
          ? 'Status: Selesai'
          : 'Status: Belum selesai';
    }

    return TaskItem(
      id: json['id'] is int ? json['id'] : int.tryParse('${json['id']}') ?? 0,
      title: json['title']?.toString() ?? 'Tanpa Judul',
      description: descriptionText,
    );
  }
}