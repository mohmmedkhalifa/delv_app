import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomerBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomerBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor: colorScheme.surface,
      indicatorColor: colorScheme.primaryContainer,
      surfaceTintColor: Colors.transparent,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.home_outlined, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.home, color: colorScheme.primary),
          label: 'الرئيسية',
        ),
        NavigationDestination(
          icon: Icon(Icons.add_circle_outline, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.add_circle, color: colorScheme.primary),
          label: 'إنشاء طلب',
        ),
        NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.receipt_long, color: colorScheme.primary),
          label: 'الطلبات',
        ),
        NavigationDestination(
          icon: Icon(Icons.notifications_outlined, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.notifications, color: colorScheme.primary),
          label: 'الإشعارات',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.person, color: colorScheme.primary),
          label: 'الملف الشخصي',
        ),
      ],
    );
  }
}

class CaptainBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CaptainBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor: colorScheme.surface,
      indicatorColor: colorScheme.primaryContainer,
      surfaceTintColor: Colors.transparent,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: [
        NavigationDestination(
          icon: Icon(Icons.home_outlined, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.home, color: colorScheme.primary),
          label: 'الرئيسية',
        ),
        NavigationDestination(
          icon: Icon(Icons.assignment_outlined, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.assignment, color: colorScheme.primary),
          label: 'الطلبات الواردة',
        ),
        NavigationDestination(
          icon: Icon(Icons.payments_outlined, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.payments, color: colorScheme.primary),
          label: 'الأرباح',
        ),
        NavigationDestination(
          icon: Icon(Icons.notifications_outlined, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.notifications, color: colorScheme.primary),
          label: 'الإشعارات',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline, color: colorScheme.onSurfaceVariant),
          selectedIcon: Icon(Icons.person, color: colorScheme.primary),
          label: 'الملف الشخصي',
        ),
      ],
    );
  }
}
