import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/flow_app_bar.dart';
import 'package:gecko/feature/home/presentation/widgets/notification_item.dart';
import 'package:material_ui/material_ui.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const _filters = ['Today', 'Yesterday', 'Earlier'];
  int _selectedFilter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FlowAppBar(title: 'Notification'),
      body: Column(
        children: [
          SizedBox(
            height: 56.h,
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, _) => SizedBox(width: 10.w),
              itemBuilder: (context, index) {
                final selected = index == _selectedFilter;
                return ChoiceChip(
                  label: Text(_filters[index]),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedFilter = index),
                  showCheckmark: false,
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  labelStyle: context.textStyles.bodySmall?.copyWith(
                    color: selected
                        ? context.theme.scaffoldBackgroundColor
                        : context.color.onPrimary,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  backgroundColor: context.color.onSecondaryContainer,
                  selectedColor: context.color.onPrimary,
                  side: BorderSide.none,
                  shape: const StadiumBorder(),
                );
              },
            ),
          ),
          Divider(
            height: 1,
            color: context.color.tertiaryContainer.withValues(alpha: 0.6),
          ),
          Expanded(
            child: _selectedFilter == 0
                ? ListView(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    children: const [
                      NotificationItem(
                        icon: Icons.card_giftcard_rounded,
                        title: 'Your \$100 joining bonus is here!',
                        message: 'Enjoy your \$100 voucher as a welcome gift.',
                        time: 'Just now',
                      ),
                    ],
                  )
                : Center(
                    child: Text(
                      "You're all caught up",
                      style: context.textStyles.bodyMedium?.copyWith(
                        color: context.color.onSecondary,
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
