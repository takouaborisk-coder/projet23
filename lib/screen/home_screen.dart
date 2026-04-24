import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_tile.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);

    final TextEditingController controller = TextEditingController();
    final TextEditingController controller1 = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo Provider"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (BuildContext context) {
              return Container(
                height: MediaQuery.of(context).size.height*0.7,
                child: Padding(padding: EdgeInsets.all(15), child: Column(
                  children: [
                    TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: "Titre de la tâche",
                      border: OutlineInputBorder(),
                    ),),
                    SizedBox(height: 25,),
                  TextField(
                    controller: controller1,
                    decoration: const InputDecoration(
                      hintText: "Ajouter une tâche...",
                      border: OutlineInputBorder(),
                    ),),

                  ElevatedButton(onPressed: (){
                      if (controller.text.isNotEmpty) {
                        taskProvider.addTask(controller.text, controller1.text);
                        controller.clear();
                        Navigator.pop(context);
                      }
                  }, child: Icon(Icons.add)),
                  ],
                ),),
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: context.watch<TaskProvider>().tasks.length,
              itemBuilder: (context, index) {
                final task = context.watch<TaskProvider>().tasks[index];

                return TaskTile(
                  task: task,
                  onToggle: () =>
                      context.read<TaskProvider>().toggleTask(index),
                  onDelete: () =>
                      context.read<TaskProvider>().deleteTask(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
