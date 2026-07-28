import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:latlong2/latlong.dart';

class MapPreview extends StatelessWidget {
  final double? pickupLatitude;
  final double? pickupLongitude;
  final double? deliveryLatitude;
  final double? deliveryLongitude;
  final double? distance;
  final int? eta;
  final double height;

  const MapPreview({
    super.key,
    this.pickupLatitude,
    this.pickupLongitude,
    this.deliveryLatitude,
    this.deliveryLongitude,
    this.distance,
    this.eta,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasPickup = pickupLatitude != null && pickupLongitude != null;
    final hasDelivery = deliveryLatitude != null && deliveryLongitude != null;

    if (!hasPickup && !hasDelivery) {
      return Container(
        height: height.h,
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.map_outlined,
                size: 40.sp,
                color: colorScheme.onSurfaceVariant,
              ),
              SizedBox(height: 8.h),
              Text(
                'الموقع غير متاح',
                style: TextStyle(
                  fontSize: 14.sp,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final pickupPoint = hasPickup
        ? LatLng(pickupLatitude!, pickupLongitude!)
        : null;
    final deliveryPoint = hasDelivery
        ? LatLng(deliveryLatitude!, deliveryLongitude!)
        : null;

    LatLng center;
    double zoom;

    if (hasPickup && hasDelivery) {
      center = LatLng(
        (pickupLatitude! + deliveryLatitude!) / 2,
        (pickupLongitude! + deliveryLongitude!) / 2,
      );
      final latDiff =
          (pickupLatitude! - deliveryLatitude!).abs();
      final lngDiff =
          (pickupLongitude! - deliveryLongitude!).abs();
      zoom = 12.0 - (latDiff + lngDiff).clamp(0, 0.5) * 10;
    } else if (hasPickup) {
      center = pickupPoint!;
      zoom = 14.0;
    } else {
      center = deliveryPoint!;
      zoom = 14.0;
    }

    return Container(
      height: height.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: center,
              initialZoom: zoom,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.none,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.delv.app',
              ),
              if (pickupPoint != null || deliveryPoint != null)
                MarkerLayer(
                  markers: [
                    if (pickupPoint != null)
                      Marker(
                        point: pickupPoint,
                        width: 40.w,
                        height: 40.h,
                        child: Icon(
                          Icons.location_on,
                          color: Colors.green,
                          size: 36.sp,
                        ),
                      ),
                    if (deliveryPoint != null)
                      Marker(
                        point: deliveryPoint,
                        width: 40.w,
                        height: 40.h,
                        child: Icon(
                          Icons.location_on,
                          color: Colors.red,
                          size: 36.sp,
                        ),
                      ),
                  ],
                ),
              if (pickupPoint != null && deliveryPoint != null)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: [pickupPoint, deliveryPoint],
                      color: colorScheme.primary,
                      strokeWidth: 3,
                    ),
                  ],
                ),
            ],
          ),
          if (distance != null || eta != null)
            Positioned(
              top: 8.h,
              left: 8.w,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 10.w,
                  vertical: 6.h,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surface.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(8.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (distance != null)
                      Text(
                        'المسافة: ${distance?.toStringAsFixed(1) ?? ''} كم',
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    if (eta != null) ...[
                      SizedBox(height: 2.h),
                      Text(
                        'الوقت: $eta دقيقة',
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          Positioned(
            bottom: 8.h,
            right: 8.w,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 8.w,
                vertical: 4.h,
              ),
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(6.r),
              ),
              child: Text(
                hasPickup ? '📍 استلام' : '📍 توصيل',
                style: TextStyle(
                  fontSize: 10.sp,
                  color: colorScheme.onPrimary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
