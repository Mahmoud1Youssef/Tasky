import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tasky/core/components/task_list_widget.dart';
import 'package:tasky/core/constants/app_sizes.dart';
import 'package:tasky/features/tasks/controllers/tasks_controller.dart';

class CompleteTasksScreen extends StatelessWidget {
  const CompleteTasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<TasksController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(AppSizes.w18),
          child: Text(
            "Completed Tasks",
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ),
        Expanded(
          child: Padding(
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
                        tasks: tasksState.completeTasks,
                        primaryEmptyMessage: "No Completed Tasks Yet",
                        secondEmptyMessage:
                            "Tasks you check off will appear here.",
                        onTap: (val, index) async {
                          if (index != null) {
                            controller.doneTask(
                              val,
                              tasksState.completeTasks[index].id,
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
        ),
      ],
    );
  }
}
