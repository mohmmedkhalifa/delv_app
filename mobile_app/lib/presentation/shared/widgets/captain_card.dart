import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../domain/entities/captain.dart';
import 'rating_widget.dart';

class CaptainCard extends StatelessWidget {
  final Captain captain;
  final VoidCallback? onTap;
  final bool isSelected;

  const CaptainCard({
    super.key,
    required this.captain,
    this.onTap,
    this.isSelected = false,
  });

  String _vehicleLabel(String? type) {
    switch (type) {
      case 'motorcycle':
        return 'دراجة نارية';
      case 'car':
        return 'سيارة';
      case 'truck':
        return 'شاحنة';
      case 'bicycle':
        return 'دراجة هوائية';
      default:
        return type ?? '---';
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final rating = captain.averageRating ?? captain.rating ?? 0;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      elevation: isSelected ? 3 : 1,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: isSelected
            ? BorderSide(color: colorScheme.primary, width: 2)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28.r,
                backgroundColor: colorScheme.surfaceContainerHighest,
                backgroundImage: captain.profileImage != null
                    ? CachedNetworkImageProvider(captain.profileImage!)
                    : null,
                child: captain.profileImage == null
                    ? Icon(
                        Icons.person,
                        size: 28.sp,
                        color: colorScheme.onSurfaceVariant,
                      )
                    : null,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      captain.fullName,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Icon(
                          Icons.directions_car_outlined,
                          size: 14.sp,
                          color: colorScheme.onSurfaceVariant,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          _vehicleLabel(captain.vehicleType),
                          style: TextStyle(
                            fontSize: 12.sp,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    RatingDisplay(
                      rating: rating,
                      size: 14.sp,
                    ),
                  ],
                ),
              ),
              if (captain.latitude != null && captain.longitude != null)
                Column(
                  children: [
                    Icon(
                      Icons.near_me,
                      size: 18.sp,
                      color: colorScheme.primary,
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      '${captain.latitude!.toStringAsFixed(2)} كم',
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              if (isSelected)
                Icon(
                  Icons.check_circle,
                  color: colorScheme.primary,
                  size: 24.sp,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
