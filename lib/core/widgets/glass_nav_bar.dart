import 'dart:ui';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class GlassNavItem {
  final String iconPath;
  final String? activeIconPath;
  final double? iconSize;

  const GlassNavItem({
    required this.iconPath,
    this.activeIconPath,
    this.iconSize,
  });
}

class GlassNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<GlassNavItem> items;
  final Color tint;
  final Color borderColor;
  final Color selectedColor;
  final Color unselectedColor;
  final double? height;
  final double blur;
  final double? iconSize;
  final double selectedScale;
  final Duration zoomDuration;
  final bool tintIcons;
  final EdgeInsets? margin;

  const GlassNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.tint = const Color.fromRGBO(255, 255, 255, 0.08),
    this.borderColor = const Color.fromRGBO(255, 255, 255, 0.12),
    this.selectedColor = Colors.blue,
    this.unselectedColor = Colors.white,
    this.height,
    this.blur = 20,
    this.iconSize,
    this.selectedScale = 1.3,
    this.zoomDuration = const Duration(milliseconds: 220),
    this.tintIcons = true,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    final barHeight = height ?? 60.h;
    final defaultIconSize = iconSize ?? 20.r;
    final barMargin =
        margin ?? EdgeInsets.symmetric(horizontal: 30.w, vertical: 16.h);
    final radius = BorderRadius.circular(barHeight / 2);

    return SafeArea(
      top: false,
      child: Padding(
        padding: barMargin,
        child: ClipRRect(
          borderRadius: radius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
            child: Container(
              height: barHeight,
              decoration: BoxDecoration(
                color: tint,
                borderRadius: radius,
                border: Border.all(color: borderColor),
              ),
              child: Row(
                children: List.generate(items.length, (index) {
                  final item = items[index];
                  final selected = index == currentIndex;
                  final color = selected ? selectedColor : unselectedColor;
                  final path = selected
                      ? (item.activeIconPath ?? item.iconPath)
                      : item.iconPath;
                  final size = item.iconSize ?? defaultIconSize;

                  return Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onTap(index),
                      child: Center(
                        child: AnimatedScale(
                          scale: selected ? selectedScale : 1.0,
                          duration: zoomDuration,
                          curve: Curves.easeOutBack,
                          child: Image.asset(
                            path,
                            width: size,
                            height: size,
                            color: tintIcons ? color : null,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
