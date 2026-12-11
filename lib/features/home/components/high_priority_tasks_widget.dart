import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tasky/core/constants/app_sizes.dart';
import 'package:tasky/core/theme/theme_controller.dart';
import 'package:tasky/core/widgets/custom_check_box.dart';
import 'package:tasky/features/tasks/controllers/tasks_controller.dart';
import 'package:tasky/features/tasks/high_priority_screen.dart';

class HighPriorityTasksWidget extends StatelessWidget {
  const HighPriorityTasksWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TasksController>(
      builder:
          (BuildContext context, TasksController controller, Widget? child) {
            final tasksList = controller.tasks;

            return Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                right: AppSizes.w16,
                left: AppSizes.w16,
                bottom: AppSizes.h4,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppSizes.r20),
                border: Border.all(
                  color: ThemeController.isDark()
                      ? Colors.transparent
                      : Color(0xFFD1DAD6),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: AppSizes.h12),
                          child: Text(
                            "High Priority Tasks",
                            style: TextStyle(
                              color: Color(0xFF15B86C),
                              fontSize: AppSizes.sp14,
                              fontWeight: FontWeight(400),
                            ),
                          ),
                        ),
                        SizedBox(height: AppSizes.h16),
                        ...tasksList.reversed
                            .where((e) => e.isHighPriority)
                            .take(4)
                            .map((element) {
                              return Padding(
                                padding: EdgeInsets.only(bottom: AppSizes.h8),
                                child: Row(
                                  children: [
                                    CustomCheckBox(
                                      value: element.isDone,
                                      onChanged: (bool? value) {
                                        controller.doneTask(value, element.id);
                                      },
                                    ),
                                    SizedBox(width: AppSizes.w8),
                                    Expanded(
                                      child: Text(
                                        element.taskName,
                                        style: element.isDone
                                            ? Theme.of(
                                                context,
                                              ).textTheme.titleLarge
                                            : Theme.of(
                                                context,
                                              ).textTheme.titleMedium,
                                        maxLines: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (BuildContext context) {
                            return HighPriorityScreen();
                          },
                        ),
                      );
                      controller.init();
                    },
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: AppSizes.w8,
                        right: AppSizes.w8,
                        bottom: AppSizes.h8,
                        top: AppSizes.h12,
                      ),
                      child: Container(
                        width: AppSizes.w40,
                        height: AppSizes.h40,
                        padding: EdgeInsets.all(AppSizes.w8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primaryContainer,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: ThemeController.isDark()
                                ? Color(0xFF6E6E6E)
                                : Color(0xFFD1DAD6),
                            width: AppSizes.w1,
                          ),
                        ),
                        child: SvgPicture.asset(
                          'assets/images/arrow_up_right.svg',
                          width: AppSizes.w24,
                          height: AppSizes.h24,
                          colorFilter: ColorFilter.mode(
                            ThemeController.isDark()
                                ? Color(0xFFC6C6C6)
                                : Color(0xFF3A4640),
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
    );
  }
}
