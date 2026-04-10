import 'package:flutter/material.dart';
import 'package:laundry_driver/src/config/theme/theme.dart';
import 'package:laundry_driver/src/core/extension/extension.dart';
import 'package:laundry_driver/src/core/widgets/widgets.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool hasLeading;
  final Widget? leading;
  final bool hasActions;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? titleColor;
  final TextStyle? titleStyle;
  final bool centerTitle;
  final VoidCallback? onLeadingPressed;
  final double? elevation;
  final bool hasSearchBar;
  final TextEditingController? searchController;
  final String? searchHint;
  final VoidCallback? onSearchTap;
  final Widget? searchSuffixIcon;
  final VoidCallback? onSearchSuffixTap;
  final double? toolbarHeight;
  final bool automaticallyImplyLeading;
  final IconData? leadingIcon;
  final Color? leadingIconColor;
  final double? leadingIconSize;
  final Function(String)? onSearchChanged;
  final bool readOnlySearch;
  final bool isIgnore;
  final Widget? bottom;

  const MainAppBar({
    super.key,
    required this.title,
    this.hasLeading = false,
    this.leading,
    this.hasActions = false,
    this.actions,
    this.backgroundColor,
    this.titleColor,
    this.titleStyle,
    this.centerTitle = true,
    this.onLeadingPressed,
    this.elevation,
    this.hasSearchBar = false,
    this.searchController,
    this.searchHint,
    this.onSearchTap,
    this.searchSuffixIcon,
    this.onSearchSuffixTap,
    this.toolbarHeight,
    this.automaticallyImplyLeading = false,
    this.leadingIcon,
    this.leadingIconColor,
    this.leadingIconSize,
    this.onSearchChanged,
    this.readOnlySearch = false,
    this.isIgnore = false,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: isIgnore,
      child: Container(
        height: toolbarHeight ?? (hasSearchBar ? 240 : 150),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [AppColors.primary, AppColors.primaryLight], begin: Alignment.topLeft, end: Alignment.bottomRight),
          boxShadow: elevation != null && elevation! > 0 ? [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: elevation!, offset: const Offset(0, 2))] : null,
        ),
        child: Stack(
          children: [
            ...[_buildRing(260, -100, null, -100, .12), _buildRing(180, -60, null, -50, .18), _buildRing(110, -20, null, -10, .24)],
            // Floating bubbles
            ..._bubblePositions.map(
              (b) => Positioned(
                top: b.$1,
                left: b.$2,
                child: Container(
                  width: b.$3,
                  height: b.$3,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: .3),
                    border: Border.all(color: Colors.white.withValues(alpha: .6), width: 1),
                  ),
                ),
              ),
            ),

            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Top Bar: Leading, Title, Actions
                    SizedBox(
                      height: 60,
                      child: Row(
                        children: [
                          // Leading
                          if (hasLeading) leading ?? MainIconBtn(size: 50, emoji: "👈", onTap: onLeadingPressed ?? () => Navigator.pop(context)),

                          // Title
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: hasLeading || hasActions ? 10 : 0),
                              child: Text(
                                title,
                                textAlign: centerTitle ? TextAlign.center : TextAlign.start,
                                style: titleStyle ?? context.textStyleH4?.copyWith(color: titleColor ?? AppColors.white, fontWeight: FontWeight.bold),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),

                          // Actions
                          if (hasLeading && !hasActions) SizedBox(width: 50, height: 50),

                          if (hasActions)
                            ...(actions ??
                                [
                                  Container(
                                    width: 50,
                                    height: 50,
                                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                                    child: Center(
                                      child: Text(
                                        "RW",
                                        style: context.textStyleMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                                      ),
                                    ),
                                  ),
                                ]),
                        ],
                      ),
                    ),

                    // Search Bar
                    if (bottom != null) bottom! else if (hasSearchBar) ...[const SizedBox(height: 15), MainSearchFiled(controller: searchController ?? TextEditingController(), onChanged: onSearchChanged, readOnly: readOnlySearch, onTap: onSearchTap, hintText: searchHint), const SizedBox(height: 10)],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize {
    double height = 80; // Base height for title bar
    if (hasSearchBar) {
      height += 85; // Add search bar height
    }
    return Size.fromHeight(toolbarHeight ?? height);
  }

  Widget _buildRing(double size, double? top, double? bottom, double right, double opacity) {
    return Positioned(
      top: top,
      bottom: bottom,
      right: right,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: opacity), width: 1.5),
        ),
      ),
    );
  }

  static const _bubblePositions = [(30.0, 60.0, 10.0), (70.0, 40.0, 6.0), (50.0, 110.0, 8.0), (90.0, 75.0, 5.0)];
}
