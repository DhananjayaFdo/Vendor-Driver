import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';
import 'package:laundry_driver/src/core/widgets/widgets.dart';

class MainSearchFiled extends StatelessWidget {
  final TextEditingController controller;
  final Function(String)? onChanged;
  final Function()? onTap;
  final bool readOnly;
  final String? hintText;
  const MainSearchFiled({super.key, required this.controller, this.onChanged, this.onTap, this.readOnly = false, this.hintText});

  @override
  Widget build(BuildContext context) {
    return MainCard(
      size: Size(double.infinity, 55),
      content: TextField(
        controller: controller,
        onChanged: onChanged,
        onTap: onTap,
        readOnly: readOnly,
        textAlign: TextAlign.start,
        style: context.textStyleLarge!.copyWith(color: AppColors.white).bold,
        maxLines: 1,
        cursorColor: AppColors.primary,
        onTapOutside: (event) => FocusManager.instance.primaryFocus!.unfocus(),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.only(top: 15.0),
          hintText: hintText ?? 'Search laundry services... ',
          hintStyle: context.textStyleLarge!.copyWith(color: AppColors.white).bold,
          prefixIcon: SizedBox(
            height: 55,
            width: 50,
            child: Center(child: Text("🔍", style: TextStyle(fontSize: 25))),
          ),

          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          disabledBorder: InputBorder.none,
        ),
      ),
    );
  }
}
