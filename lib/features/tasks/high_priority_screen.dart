import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tasky/core/components/task_list_widget.dart';
import 'package:tasky/core/constants/app_sizes.dart';
import 'package:tasky/features/tasks/controllers/tasks_controller.dart';

class HighPriorityScreen extends StatelessWidget {
  const HighPriorityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<TasksController>();

    return Scaffold(
      appBar: AppBar(title: Text("High Priority Tasks")),
      body: Padding(
        padding: EdgeInsets.all(AppSizes.w16),
        child: controller.isLoading
            ? Center(
                child: CircularProgressIndicator(
                  color: Color(0xFFFFFCFC),
                  backgroundColor: Color(0xFF15B86C),
                  strokeWidth: 3,
                ),
              )
            : Consumer<TasksController>(
                builder: (BuildContext context, TasksController tasksState, Widget? child) {
                  return TaskListWidget(
                    tasks: tasksState.highPriorityTasks,
                    primaryEmptyMessage: "No Pending Tasks",
                    secondEmptyMessage:
                        "You're all set! Add new tasks whenever you're ready.",
                    onTap: (val, index) async {
                      if (index != null) {
                        controller.doneTask(
                          val,
                          tasksState.highPriorityTasks[index].id,
                        );
                      }
                    },
                    onDelete: (int id) {
                      controller.deleteTask(id);
                    },
                    onEdit: () {
                      controller.init();
                    },
                  );
                },
              ),
      ),
    );
  }
}
