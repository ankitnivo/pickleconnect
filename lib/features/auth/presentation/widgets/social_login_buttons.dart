import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

class SocialLoginButtons extends StatelessWidget {
  const SocialLoginButtons({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Google Sign In
        OutlinedButton.icon(
          onPressed: () {
            // TODO: Implement Google Sign In
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Google Sign In will be implemented'),
              ),
            );
          },
          icon: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: Colors.white,
            ),
            child: const Icon(
              Icons.g_mobiledata,
              size: 18,
              color: Colors.red,
            ),
          ),
          label: const Text('Continue with Google'),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color.fromRGBO(26, 28, 30, 1),
            side: const BorderSide(color: Color.fromRGBO(116, 119, 127, 1)),
            minimumSize: const Size(double.infinity, 48),
            textStyle: AppTextStyles.labelLarge,
          ),
        ),
        
        const SizedBox(height: 12),
        
        // Apple Sign In (iOS only)
        if (Theme.of(context).platform == TargetPlatform.iOS)
          OutlinedButton.icon(
            onPressed: () {
              // TODO: Implement Apple Sign In
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Apple Sign In will be implemented'),
                ),
              );
            },
            icon: const Icon(
              Icons.apple,
              size: 20,
              color: Colors.black,
            ),
            label: const Text('Continue with Apple'),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.onSurface,
              side: const BorderSide(color: AppColors.outline),
              minimumSize: const Size(double.infinity, 48),
              textStyle: AppTextStyles.labelLarge,
            ),
          ),
      ],
    );
  }
}