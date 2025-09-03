import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:get/get.dart';
import 'package:login/constants/routes.dart';
import 'package:login/pages/controllers/task_controller.dart';
import 'package:login/pages/models/task_model.dart';
import 'package:login/pages/task_register_page.dart';

class TaskPage extends StatelessWidget {
 final TaskController controller = Get.find();
  TaskPage({super.key});



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.toNamed(Routes.dashboard);
          },
          icon: Icon(Icons.arrow_back, color: Colors.orange, size: 32),
        ),
        title: Text(
          'Task page',
          style: TextStyle(color: Colors.orange, fontSize: 32),
        ),
        backgroundColor: Colors.black,
      ),

      body: Padding(
        padding: const EdgeInsets.all(1.0),
        child: Obx(() {
          if (controller.tasks.isEmpty) {
            return const Center(
              child: Text(
                "No tasks registered yet",
                style: TextStyle(color: Colors.orange, fontSize: 32),
              ),
            );
          }
          return ListView.builder(

            itemCount: Get.find<TaskController>().tasks.length,
            itemBuilder: (context, index) {
              final task = Get.find<TaskController>().tasks[index];
              return Slidable(
                endActionPane: ActionPane(
                  motion: const ScrollMotion(),
                  children: [
                    SlidableAction(
                      onPressed: (context) {
                       Get.to(()=>TaskRegisterPage(),arguments:task);
                    //  Get.to(TaskRegisterPage(Task: task.name));
                      //  controller.editTask(task.name , task.name);
                      },
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.orange,
                      icon: Icons.edit,
                      label: 'Edit',
                    ),
                    SlidableAction(
                      onPressed: (context) {
                        Get.find<TaskController>().deleteTasks(task.name);
                      },
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.orange,
                      icon: Icons.delete,
                      label: 'Delete',
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Card(
                    shape: RoundedSuperellipseBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: Colors.white),
                    ),
                    color: Colors.grey[900],
                    child: ListTile(
                      title: Text(
                        task.name,
                        style: TextStyle(fontSize: 25, color: Colors.white),
                      ),
                      subtitle: Text(
                        "${task.name} | Project: ${task.project}",
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () {},
        child: IconButton(
          onPressed: () {
            Get.toNamed(Routes.taskRegisterPage);
          },
          icon: Icon(Icons.add, color: Colors.black, size: 35),
        ),
      ),
    );
  }
}
