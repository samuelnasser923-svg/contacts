import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../theme/app_theme.dart';

/// Frame "Home Screen" empty state: the empty-list animation with
/// "There Is No Contacts Added Here" under it.
class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final k = context.k;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // The Lottie canvas is square with the drawing small in the middle;
          // overflow it so the drawing itself fills the design's 164 x 103 box.
          SizedBox(
            width: 164 * k,
            height: 103 * k,
            child: ClipRect(
              child: OverflowBox(
                maxWidth: 350 * k,
                maxHeight: 350 * k,
                child: Lottie.asset(
                  'assets/animations/empty_list.json',
                  fit: BoxFit.contain,
                  repeat: true,
                ),
              ),
            ),
          ),
          SizedBox(height: 139 * k),
          Text(
            'There Is No Contacts Added Here',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.cream,
              fontSize: 20 * k,
              fontWeight: FontWeight.w500,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
