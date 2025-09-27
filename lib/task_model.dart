class TaskModel {
  int? id;
  String title;
  bool isCompleted;
  String date;

  TaskModel({
    this.id,
    required this.title,
    required this.isCompleted,
    required this.date,
  });
  factory TaskModel.fromMap(Map<String, dynamic> map) {
    return TaskModel(
      title: map['title'],
      isCompleted: map['isCompleted'] == 1 ? true : false,
      date: map['date'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'isCompleted': isCompleted ? 1 : 0,
      'date': date,
    };
  }
}
