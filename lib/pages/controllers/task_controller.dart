import 'package:get/get.dart';
import '../models/task_model.dart';

class TaskController extends GetxController {
  RxList<Task> tasks = <Task>[].obs;

  void addTask(Task task) {
    tasks.add(task);
  }

  void updateTask(int index, String newName, String newProject) {
    if (index >= 0 && index < tasks.length) {
      tasks[index].name = newName;
      tasks[index].project = newProject;
      tasks.refresh();
    }
  }

  void deleteTask(int index) {
    if (index >= 0 && index < tasks.length) {
      tasks.removeAt(index);
      tasks.refresh();
    }
  }
}

