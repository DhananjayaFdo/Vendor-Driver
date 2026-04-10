import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';

class MainTextField extends StatefulWidget {
  final TextEditingController textEditingController;
  final String? Function(String?)? validator;
  final TextInputType textInputType;
  final void Function()? onTap;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;

  // Icon properties
  final bool isPassword;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool isPrefix;
  final bool isSuffix;
  final Color? prefixIconColor;
  final Color? suffixIconColor;
  final VoidCallback? onSuffixIconTap;
  final String? prefixSvgIcon;
  final String? prefixEmogi;
  final String? suffixSvgIcon;
  final double? iconSize;
  final bool isRequired;

  // Text properties
  final TextAlign textAlign;
  final String? title;
  final String labelText;
  final String hint;
  final bool isLabel;
  final bool isHint;
  final TextStyle? titleStyle;
  final Color? titleColor;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;

  // Styling properties
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? contentPadding;
  final bool isColored;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final double? borderRadius;
  final double? borderWidth;
  final double? focusedBorderWidth;
  final Color? readOnlyColor;

  // Behavior properties
  final bool isReadOnly;
  final bool autofocus;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final TextCapitalization textCapitalization;
  final AutovalidateMode? autovalidateMode;
  final FocusNode? focusNode;
  final Iterable<String>? autofillHints;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;
  final String? counterText;
  final bool hasForgotPassBtn;
  final void Function()? onPressedFPBtn;

  const MainTextField({
    super.key,
    required this.textEditingController,
    this.validator,
    this.textInputType = TextInputType.text,
    this.onTap,
    this.onChanged,
    this.onFieldSubmitted,
    this.isRequired = false,

    // Icons
    this.isPassword = false,
    this.prefixIcon,
    this.suffixIcon,
    this.isPrefix = false,
    this.isSuffix = false,
    this.prefixIconColor,
    this.suffixIconColor,
    this.onSuffixIconTap,
    this.prefixSvgIcon,
    this.suffixSvgIcon,
    this.prefixEmogi,
    this.iconSize = 20,

    // Text
    this.textAlign = TextAlign.start,
    this.title,
    this.labelText = '',
    this.hint = '',
    this.isLabel = false,
    this.isHint = true,
    this.titleStyle,
    this.textStyle,
    this.titleColor,
    this.hintStyle,
    this.labelStyle,

    // Styling
    this.padding,
    this.contentPadding,
    this.isColored = false,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.borderRadius,
    this.borderWidth,
    this.focusedBorderWidth,
    this.readOnlyColor,

    // Behavior
    this.isReadOnly = false,
    this.autofocus = false,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.textCapitalization = TextCapitalization.none,
    this.autovalidateMode,
    this.focusNode,
    this.autofillHints,
    this.inputFormatters,
    this.enabled = true,
    this.counterText,
    this.hasForgotPassBtn = false,
    this.onPressedFPBtn,
  });

  @override
  State<MainTextField> createState() => _MainTextFieldState();
}

class _MainTextFieldState extends State<MainTextField> {
  late bool _obscureText;
  late FocusNode _internalFocusNode;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
    _internalFocusNode = widget.focusNode ?? FocusNode();
    _internalFocusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _internalFocusNode.removeListener(_onFocusChange);
    if (widget.focusNode == null) {
      _internalFocusNode.dispose();
    }
    super.dispose();
  }

  void _onFocusChange() {
    setState(() {
      _isFocused = _internalFocusNode.hasFocus;
    });
  }

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  OutlineInputBorder _buildBorder({bool isFocused = false, bool isError = false}) {
    if (isError) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 18),
        borderSide: BorderSide(color: widget.errorBorderColor ?? Theme.of(context).colorScheme.error, width: 1.5),
      );
    }

    if (isFocused) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 18),
        borderSide: BorderSide(color: widget.focusedBorderColor ?? AppColors.primary, width: 2),
      );
    }

    // 👇 No visible border when not focused
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius ?? 18),
      borderSide: BorderSide(color: AppColors.primaryLight, width: 1),
    );
  }

  Widget? _buildPrefixIcon() {
    if (!widget.isPrefix) return null;

    if (widget.prefixEmogi != null) {
      return Padding(
        padding: const EdgeInsets.all(15),
        child: Text(widget.prefixEmogi!, style: TextStyle(fontSize: widget.iconSize)),
      );
    }

    // Priority: SVG icon > Regular icon
    if (widget.prefixSvgIcon != null) {
      return Padding(
        padding: const EdgeInsets.all(15),
        child: SvgPicture.asset(widget.prefixSvgIcon!, width: widget.iconSize, height: widget.iconSize, colorFilter: widget.prefixIconColor != null ? ColorFilter.mode(widget.prefixIconColor!, BlendMode.srcIn) : ColorFilter.mode(_isFocused ? AppColors.primary : AppColors.grey60, BlendMode.srcIn)),
      );
    }

    if (widget.prefixIcon != null) {
      return Icon(widget.prefixIcon, color: widget.prefixIconColor ?? (_isFocused ? AppColors.primary : AppColors.grey80), size: widget.iconSize);
    }

    return null;
  }

  Widget? _buildSuffixIcon() {
    // Password visibility toggle (highest priority)
    if (widget.isPassword) {
      return IconButton(
        onPressed: _toggleObscureText,
        icon: Icon(_obscureText ? Icons.visibility_off : Icons.visibility, size: widget.iconSize, color: AppColors.grey80),
        splashRadius: 20,
      );
    }

    // Custom suffix icon
    if (widget.isSuffix) {
      // SVG suffix icon
      if (widget.suffixSvgIcon != null) {
        return IconButton(
          onPressed: widget.onSuffixIconTap,
          icon: SvgPicture.asset(widget.suffixSvgIcon!, width: widget.iconSize, height: widget.iconSize, colorFilter: widget.suffixIconColor != null ? ColorFilter.mode(widget.suffixIconColor!, BlendMode.srcIn) : ColorFilter.mode(AppColors.grey80, BlendMode.srcIn)),
          splashRadius: 20,
        );
      }

      // Regular suffix icon
      if (widget.suffixIcon != null) {
        return IconButton(
          onPressed: widget.onSuffixIconTap,
          icon: Icon(widget.suffixIcon, size: widget.iconSize, color: widget.suffixIconColor ?? AppColors.grey80),
          splashRadius: 20,
        );
      }
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: widget.padding ?? const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          if (widget.title != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Flexible(
                    child: Text(widget.title!, style: widget.titleStyle ?? context.textStyleMedium!.bold.copyWith(color: widget.titleColor)),
                  ),
                  if (widget.isRequired) Text(" *", style: widget.titleStyle ?? context.textStyleLarge!.bold.copyWith(color: AppColors.error)),
                  Spacer(),

                  if (widget.hasForgotPassBtn)
                    TextButton(
                      onPressed: widget.onPressedFPBtn,
                      style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size(50, 20), tapTargetSize: MaterialTapTargetSize.shrinkWrap, alignment: Alignment.centerRight),
                      child: Text("Forgot password?", style: context.textStyleMedium!.copyWith(color: AppColors.primary)),
                    ),
                ],
              ),
            ),

          // Text Field
          TextFormField(
            controller: widget.textEditingController,
            validator: widget.validator,
            keyboardType: widget.textInputType,
            // textInputAction: widget.maxLines == 1 ? TextInputAction.next : TextInputAction.newline,

            // Behavior
            onTap: widget.onTap,
            onChanged: widget.onChanged,
            onFieldSubmitted: widget.onFieldSubmitted,
            readOnly: widget.isReadOnly,
            enabled: widget.enabled,
            focusNode: _internalFocusNode,
            autofocus: widget.autofocus,
            autocorrect: false,
            obscureText: _obscureText,
            textAlign: widget.textAlign,
            textCapitalization: widget.textCapitalization,
            autovalidateMode: widget.autovalidateMode,
            autofillHints: widget.autofillHints,
            inputFormatters: widget.inputFormatters,
            onTapOutside: (event) => FocusManager.instance.primaryFocus!.unfocus(),

            // Lines and length
            maxLines: widget.isPassword ? 1 : widget.maxLines,
            minLines: widget.minLines,
            maxLength: widget.maxLength,

            // Style
            style: widget.textStyle ?? Theme.of(context).textTheme.bodyMedium,

            decoration: InputDecoration(
              // Fill
              filled: true,
              fillColor:
                  widget.fillColor ??
                  (!widget.enabled
                      ? AppColors.fieldBg
                      : widget.isReadOnly
                      ? widget.readOnlyColor ?? Color(0xFFecf1f7)
                      : AppColors.fieldBg),

              // Padding
              contentPadding: widget.contentPadding ?? const EdgeInsets.symmetric(vertical: 20, horizontal: 15),

              // Icons
              prefixIcon: _buildPrefixIcon(),
              suffixIcon: _buildSuffixIcon(),

              // Label
              labelText: widget.isLabel ? widget.labelText : null,
              labelStyle: widget.labelStyle ?? Theme.of(context).textTheme.bodyMedium?.copyWith(color: _isFocused ? AppColors.primary : AppColors.grey80),
              floatingLabelBehavior: FloatingLabelBehavior.auto,

              // Hint
              hintText: widget.isHint ? widget.hint : null,
              hintStyle: widget.hintStyle ?? Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.grey60),

              // Counter
              counterText: widget.counterText ?? (widget.maxLength != null ? null : ''),
              counterStyle: Theme.of(context).textTheme.bodySmall,

              // Borders
              border: _buildBorder(),
              enabledBorder: _buildBorder(),
              focusedBorder: _buildBorder(isFocused: true),
              errorBorder: _buildBorder(isError: true),
              focusedErrorBorder: _buildBorder(isFocused: true, isError: true),
              disabledBorder: _buildBorder(),

              // Error style
              errorStyle: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 12, color: Theme.of(context).colorScheme.error),
              errorMaxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
