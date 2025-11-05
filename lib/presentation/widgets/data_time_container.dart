import 'package:task_app/core/network/cache_helper.dart';
import 'package:task_app/core/utils/app_colors.dart';
import 'package:task_app/core/utils/media_extension.dart';
import 'package:flutter/material.dart';

class DateTimeContainer extends StatelessWidget {
  DateTimeContainer({
    super.key,
    required this.title,
    required this.icon,
    required this.onPress,
    required this.dateTime,
  });
  final String title;
  final IconData icon;
  VoidCallback onPress;
  final String dateTime;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Material(
          elevation: 2,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            width: context.width * .93,
            height: context.height * .07,
            decoration: BoxDecoration(
              // color: AppColors.white,
              borderRadius: BorderRadius.circular(15),
            ),
            child: ElevatedButton(
              style: ButtonStyle(
                overlayColor: WidgetStatePropertyAll(AppColors.white),
              ),
              onPressed: onPress,
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Icon(
                      icon,
                      color:
                          CacheHelper.sharedPreferences
                                  ?.getBool("isDark")
                                  .toString() ==
                              "false"
                          ? AppColors.primary
                          : AppColors.white,
                      size: 28,
                    ),
                    Text(
                      title,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      dateTime,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
