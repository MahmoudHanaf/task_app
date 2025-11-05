import 'package:task_app/core/utils/app_colors.dart';
import 'package:task_app/core/utils/app_strings.dart';
import 'package:task_app/core/utils/assets_manager.dart';
import 'package:task_app/core/utils/media_extension.dart';
import 'package:task_app/core/utils/sizedbox_extension.dart';
import 'package:task_app/presentation/widgets/default_button_widget.dart';
import 'package:flutter/material.dart';

class InternetConnectionAlert extends StatelessWidget {
  const InternetConnectionAlert({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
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
              AppStrings.noInternet,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: AppColors.blackColor,
              ),
            ),
            25.ph,
            DefaultButton(
              onPressed: () {
                Navigator.pop(context);
              },
              width: context.width * .65,
              text: "حسناً",
              color: AppColors.primary,
              textColor: AppColors.white,
            ),
          ],
        ),
      ),
    );
  }
}
