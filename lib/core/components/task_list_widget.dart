import 'package:material_ui/material_ui.dart';
import 'package:tasky/core/constants/app_sizes.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/core/components/build_empty_state_widget.dart';
import 'package:tasky/core/components/task_item_widget.dart';

class TaskListWidget extends StatelessWidget {
  const TaskListWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    required this.primaryEmptyMessage,
    required this.secondEmptyMessage,
    required this.onDelete,
    required this.onEdit,
  });

  final List<TaskModel> tasks;
  final Function(bool?, int?) onTap;
  final Function(int) onDelete;
  final Function onEdit;
  final String? primaryEmptyMessage;
  final String? secondEmptyMessage;

  @override
  Widget build(BuildContext context) {
    return tasks.isEmpty
        ? BuildEmptyStateWidget(
            primaryEmptyMessage: primaryEmptyMessage,
            secondEmptyMessage: secondEmptyMessage,
          )
        : ListView.separated(
            padding: EdgeInsets.only(bottom: AppSizes.h56),
            itemCount: tasks.length,
            itemBuilder: (BuildContext context, int index) {
              return TaskItemWidget(
                model: tasks[index],
                onChanged: (bool? value) {
                  onTap(value, index);
                },
                onDelete: (int id) {
                  onDelete(id);
                },
                onEdit: () => onEdit(),
              );
            },
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(height: AppSizes.h8);
            },
          );
  }
}
