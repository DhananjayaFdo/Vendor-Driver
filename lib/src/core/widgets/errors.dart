import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class ServicesErrorShower extends StatelessWidget {
  final List<(int, String)> errors;
  final int index;
  final EdgeInsetsGeometry? padding;
  const ServicesErrorShower({super.key, required this.errors, required this.index, this.padding});

  @override
  Widget build(BuildContext context) {
    bool hasError = errors.any((e) => e.$1 == index);
    return hasError
        ? Padding(
            padding: padding ?? EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [...errors.where((e) => e.$1 == index).map((e) => Text(e.$2, style: context.textStyleSmall!.copyWith(color: AppColors.red)))],
            ),
          )
        : SizedBox.shrink();
  }
}
