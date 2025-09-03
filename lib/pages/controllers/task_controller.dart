import 'package:get/get.dart';
import '../models/task_model.dart';
class TaskController extends GetxController {
  RxList tasks= <Task>[].obs;

  void addTask( String project) {
    tasks.add(Task.new_task( project: project));
  }

  void updateTask( String newName, String newProject) {
    final index = tasks.indexWhere((task) => task.name == newName);
    if (index != -1) {
      tasks[index].name = newName;
      tasks[index].project = newProject;
      tasks.refresh();
    }
  }


  void deleteTasks(String name){
    tasks.removeWhere((tasks)=>tasks.name==name);
    tasks.refresh();
  }

  }
