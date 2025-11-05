import 'package:flutter/material.dart';
import 'package:task_app/core/utils/app_colors.dart';
import 'package:task_app/core/utils/app_strings.dart';
import 'package:task_app/core/utils/assets_manager.dart';
import 'package:task_app/core/utils/media_extension.dart';
import 'package:task_app/core/utils/sizedbox_extension.dart';
import 'package:task_app/presentation/widgets/default_button_widget.dart';

class AlertDailogContent extends StatelessWidget {
  const AlertDailogContent({
    super.key,
    required this.title,
    required this.onTap,
  });
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: AlertDialog(
        backgroundColor: AppColors.white,
        content: Container(
          height: context.height * .3,
          width: context.width * .98,
          decoration: const BoxDecoration(color: AppColors.white),
          child: Column(
            children: [
              Image.asset(
                Assets.logo,
                width: context.width * .15,
                height: context.height * .12,
              ),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: AppColors.blackColor,
                ),
              ),
              25.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  DefaultButton(
                    onPressed: onTap,
                    width: context.width * .3,
                    color: AppColors.primary,
                    text: AppStrings.ok,
                    textColor: AppColors.white,
                  ),
                  DefaultButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    width: context.width * .3,
                    color: AppColors.primary,
                    text: AppStrings.cancel,
                    textColor: AppColors.white,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
