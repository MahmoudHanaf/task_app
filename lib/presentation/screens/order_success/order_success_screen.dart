import 'package:task_app/config/routes/app_routes.dart';
import 'package:task_app/core/utils/app_colors.dart';
import 'package:task_app/core/utils/app_strings.dart';
import 'package:task_app/core/utils/media_extension.dart';
import 'package:task_app/core/utils/sizedbox_extension.dart';
import 'package:task_app/presentation/widgets/default_button_widget.dart';
import 'package:flutter/material.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        //  color: AppColors.lightgreyColor,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Center(
              child: CircleAvatar(
                radius: context.width * .16,
                backgroundColor: AppColors.primary,
                child: CircleAvatar(
                  radius: context.width * .135,
                  backgroundColor: AppColors.white,
                  child: Icon(Icons.check, color: AppColors.primary, size: 85),
                ),
              ),
            ),
            10.ph,
            Text(
              "لقد تم تأكيد حجزك بنجاح",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w800,
                fontSize: 22,
              ),
            ),
            const Spacer(),

            /// button
            DefaultButton(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  Routes.home,
                  (route) => false,
                );
              },
              width: context.width * .93,
              textColor: AppColors.white,
              color: AppColors.primary,
              text: AppStrings.home,
              height: context.height * .062,
            ),
            30.ph,
          ],
        ),
      ),
    );
  }
}
