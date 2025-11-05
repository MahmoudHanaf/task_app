import 'package:flutter/material.dart';
import 'package:task_app/config/routes/app_routes.dart';
import 'package:task_app/core/network/cache_helper.dart';
import 'package:task_app/core/utils/app_colors.dart';
import 'package:task_app/core/utils/assets_manager.dart';
import 'package:task_app/core/utils/media_extension.dart';
import 'package:task_app/core/utils/sizedbox_extension.dart';

class SplachScreen extends StatefulWidget {
  const SplachScreen({super.key});

  @override
  State<SplachScreen> createState() => _SplachScreenState();
}

class _SplachScreenState extends State<SplachScreen> {
  @override
  void initState() {
    init();
    super.initState();
  }

  Future init() async {
    await Future.delayed(const Duration(seconds: 3)).then((value) {
      if (CacheHelper.getData(key: "registered") == "true") {
        return Navigator.pushNamedAndRemoveUntil(
          context,
          Routes.home,
          (route) => false,
        );
      } else {
        return Navigator.pushNamedAndRemoveUntil(
          context,
          Routes.home,
          (route) => false,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: SizedBox(
        width: context.width * 1,
        height: context.height * 1,
        // color: AppColors.white,
        child: Center(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(context.width * .28),
                ),
                child: Image.asset(
                  Assets.logo,
                  width: context.width * .45,
                  height: context.height * .22,
                  fit: BoxFit.cover,
                ),
              ),
              2.ph,
            ],
          ),
        ),
      ),
    );
  }
}
