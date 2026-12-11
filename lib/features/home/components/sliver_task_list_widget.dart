import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tasky/core/components/build_empty_state_widget.dart';
import 'package:tasky/core/components/task_item_widget.dart';
import 'package:tasky/core/constants/app_sizes.dart';
import 'package:tasky/features/tasks/controllers/tasks_controller.dart';

class SliverTaskListWidget extends StatelessWidget {
  const SliverTaskListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TasksController>(
      builder:
          (BuildContext context, TasksController controller, Widget? child) {
            final tasksList = controller.tasks;

            return controller.isLoading
                ? SliverToBoxAdapter(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: Color(0xFFFFFCFC),
                        backgroundColor: Color(0xFF15B86C),
                        strokeWidth: 3,
                      ),
                    ),
                  )
                : tasksList.isEmpty
                ? SliverToBoxAdapter(
                    child: BuildEmptyStateWidget(
                      primaryEmptyMessage: "No Tasks Available",
                      secondEmptyMessage:
                          "Tap 'Add New Task' to plan your day.",
                    ),
                  )
                : SliverPadding(
                    padding: EdgeInsets.only(bottom: AppSizes.h80),
                    sliver: SliverList.separated(
                      itemCount: tasksList.length,
                      itemBuilder: (BuildContext context, int index) {
                        return TaskItemWidget(
                          model: tasksList[index],
                          onChanged: (bool? value) {
                            controller.doneTask(value, tasksList[index].id);
                          },
                          onDelete: (int id) {
                            controller.deleteTask(id);
                          },
                          onEdit: () {
                            controller.init();
                          },
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return SizedBox(height: AppSizes.h8);
                      },
                    ),
                  );
          },
    );
  }
}
