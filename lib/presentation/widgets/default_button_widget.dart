import 'package:flutter/material.dart';
import 'package:task_app/core/utils/app_colors.dart';

class DefaultButton extends StatelessWidget {
  final Function() onPressed;
  final String text;
  final double width;
  final double height;
  final bool withBorder;
  final bool isIcon;
  final bool isText;
  final String svgPath;
  final Color? color;
  final Color? textColor;
  final Color? iconColor;
  const DefaultButton({
    super.key,
    required this.onPressed,
    this.text = '',
    required this.width,
    this.withBorder = false,
    this.isIcon = false,
    this.svgPath = '',
    this.color,
    this.isText = true,
    this.height = 42,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ButtonStyle(
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          padding: const WidgetStatePropertyAll(EdgeInsets.zero),
          overlayColor: WidgetStatePropertyAll(AppColors.white.withOpacity(.3)),
          backgroundColor: WidgetStatePropertyAll(color ?? AppColors.primary),
          shadowColor: const WidgetStatePropertyAll(Colors.transparent),
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: textColor != null
              ? Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                )
              : Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: withBorder ? AppColors.white : null,
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
        ),
      ),
    );

    // ElevatedButton(
    //   onPressed: onPressed,
    //   style: ButtonStyle(
    //     shape: MaterialStateProperty.all<RoundedRectangleBorder>(
    //       RoundedRectangleBorder(
    //         borderRadius: BorderRadius.circular(10),
    //       ),
    //     ),
    //     padding: const MaterialStatePropertyAll(EdgeInsets.zero),
    //     minimumSize: MaterialStateProperty.all(
    //       Size(context.width * .8, height),
    //     ),
    //     overlayColor: MaterialStatePropertyAll(
    //         withBorder ? AppColors.primary : AppColors.white.withOpacity(.3)),
    //     backgroundColor:
    //         MaterialStateProperty.all(withBorder ? Colors.transparent : color),
    //     shadowColor: MaterialStateProperty.all(Colors.transparent),
    //     side: withBorder
    //         ? MaterialStatePropertyAll(BorderSide(color: AppColors.primary))
    //         : null,
    //   ),
    //   child: Row(
    //     mainAxisSize: MainAxisSize.min,
    //     children: [
    //       if (isIcon)
    //         SvgPicture.asset(
    //           svgPath,
    //           height: 22,
    //           width: 22,
    //           fit: BoxFit.fill,
    //           color: iconColor,
    //         ),
    //       if (isIcon && isText)
    //         SizedBox(
    //           width: 20,
    //         ),
    //       if (isText)
    //         Text(
    //           text,
    //           style: textColor != null
    //               ? Theme.of(context)
    //                   .textTheme
    //                   .titleMedium
    //                   ?.copyWith(color: textColor)
    //               : Theme.of(context)
    //                   .textTheme
    //                   .titleMedium
    //                   ?.copyWith(color: withBorder ? AppColors.primary : null),
    //         ),
    //     ],
    //   ),
    // );
  }
}
