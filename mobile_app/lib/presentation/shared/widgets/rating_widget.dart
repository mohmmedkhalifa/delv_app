import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RatingDisplay extends StatelessWidget {
  final double rating;
  final double size;
  final Color? filledColor;
  final Color? unfilledColor;

  const RatingDisplay({
    super.key,
    required this.rating,
    this.size = 16,
    this.filledColor,
    this.unfilledColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(5, (index) {
          final starValue = index + 1;
          final isFull = rating >= starValue;
          final isHalf = rating >= starValue - 0.5 && rating < starValue;
          return Padding(
            padding: EdgeInsets.only(left: 2.w),
            child: Icon(
              isFull
                  ? Icons.star
                  : isHalf
                      ? Icons.star_half
                      : Icons.star_border,
              size: size,
              color: isFull || isHalf
                  ? (filledColor ?? Colors.amber)
                  : (unfilledColor ?? colorScheme.onSurfaceVariant.withValues(alpha: 0.3)),
            ),
          );
        }),
      ),
    );
  }
}

class RatingInput extends StatefulWidget {
  final int rating;
  final ValueChanged<int> onChanged;
  final double size;

  const RatingInput({
    super.key,
    this.rating = 0,
    required this.onChanged,
    this.size = 32,
  });

  @override
  State<RatingInput> createState() => RatingInputState();
}

class RatingInputState extends State<RatingInput> {
  late int _rating;

  @override
  void initState() {
    super.initState();
    _rating = widget.rating;
  }

  @override
  void didUpdateWidget(RatingInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.rating != oldWidget.rating) {
      _rating = widget.rating;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(5, (index) {
          return GestureDetector(
            onTap: () {
              setState(() => _rating = index + 1);
              widget.onChanged(index + 1);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Icon(
                index < _rating ? Icons.star : Icons.star_border,
                size: widget.size,
                color: index < _rating ? Colors.amber : Colors.grey.shade400,
              ),
            ),
          );
        }),
      ),
    );
  }
}
