import 'package:task_app/core/network/cache_helper.dart';
import 'package:task_app/core/utils/app_colors.dart';
import 'package:task_app/core/utils/media_extension.dart';
import 'package:flutter/material.dart';

class BookingContainer extends StatelessWidget {
  const BookingContainer({
    super.key,
    required this.start,
    required this.end,
    required this.status,
  });
  final String start;
  final String end;
  final String status;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Center(
        child: Material(
          elevation: 2,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            width: context.width * .93,
            height: context.height * .055,
            decoration: BoxDecoration(
              // color: AppColors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.defaultColor, width: 2),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  alignment: Alignment.center,
                  width: context.width * .3,
                  height: context.height * .04,
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(color: AppColors.blackColor, width: 2),
                    ),
                  ),
                  child: Text(
                    textAlign: TextAlign.center,
                    start,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  width: context.width * .3,
                  height: context.height * .04,
                  decoration: BoxDecoration(
                    border: Border(
                      left: BorderSide(color: AppColors.blackColor, width: 2),
                    ),
                  ),
                  child: Text(
                    end,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.center,
                  width: context.width * .3,
                  height: context.height * .04,
                  child: Text(
                    status,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color:
                          CacheHelper.sharedPreferences
                                      ?.getBool("isDark")
                                      .toString() ==
                                  "false" ||
                              CacheHelper.sharedPreferences
                                      ?.getBool("isDark")
                                      .toString() ==
                                  "null"
                          ? AppColors.primary
                          : AppColors.white,
                    ),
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
