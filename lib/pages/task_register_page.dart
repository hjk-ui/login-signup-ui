import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:login/pages/controllers/task_controller.dart';
import 'package:login/pages/models/task_model.dart';
import 'task_page.dart';

class TaskRegisterPage extends StatelessWidget {
  final TaskController controller = Get.find();
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final projectController = TextEditingController();

  TaskRegisterPage({super.key}) {
    final args = Get.arguments;
    if (args != null && args["task"] != null) {
      final task = args["task"] as Task;
      nameController.text = task.name;
      projectController.text = task.project;
    }
  }
  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;
    final isEdit = args != null && args["task"] != null;
    final index = args?["index"];

    return Scaffold(
      backgroundColor: Colors.black12,
      appBar: AppBar(
        title: Text(
          isEdit ? "Edit Task" : "Task Registration",
          style: const TextStyle(color: Colors.orange, fontSize: 32),
        ),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Center(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: TextFormField(
                    style: const TextStyle(color: Colors.orange, height: 2),
                    controller: nameController,
                    decoration: const InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.orange),
                      ),
                      labelText: "Name",
                      labelStyle:
                      TextStyle(color: Colors.orange, fontSize: 20),
                      icon: Icon(Icons.person, color: Colors.orange, size: 30),
                    ),
                    validator: (val) =>
                    val!.isEmpty ? "Enter Name" : null,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: TextFormField(
                    style: const TextStyle(color: Colors.orange, height: 2),
                    controller: projectController,
                    decoration: const InputDecoration(
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.orange),
                      ),
                      labelText: "Project",
                      labelStyle:
                      TextStyle(color: Colors.orange, fontSize: 20),
                      icon: Icon(
                        Icons.panorama_photosphere,
                        color: Colors.orange,
                        size: 30,
                      ),
                    ),
                    validator: (val) =>
                    val!.isEmpty ? "Enter Project" : null,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.orange,
                    shadowColor: Colors.orange,
                    elevation: 8,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (isEdit) {
                        controller.updateTask(
                          index,
                          nameController.text,
                          projectController.text,
                        );
                      } else {
                        controller.addTask(Task(
                          name: nameController.text,
                          project: projectController.text,
                        ));
                      }

                      Get.off(() => TaskPage());
                      nameController.clear();
                      projectController.clear();
                    }
                  },
                  child: Text(
                    isEdit ? "Update" : "Submit",
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
