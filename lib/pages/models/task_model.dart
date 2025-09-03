import 'package:get/get.dart';
class Task {
  String name;
  String project;
  Task({
    required this.name,
    required this.project,
  });
  factory Task.new_task({required String project}) {
    return Task(
      project: project, name: 'name',
    );
  }

}
