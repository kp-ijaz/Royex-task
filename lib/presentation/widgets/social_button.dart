import 'package:flutter/material.dart';
import 'package:royextask/core/constants/app_colors.dart';

class SocialButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback onPressed;

  const SocialButton({
    Key? key,
    required this.iconPath,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(25),
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.inputBorder),
          color: AppColors.white,
        ),
        child: Icon(
          iconPath == 'facebook' ? Icons.facebook : Icons.g_mobiledata,
          size: 24,
          color: iconPath == 'facebook'
              ? const Color(0xFF1877F2)
              : const Color(0xFFDB4437),
        ),
      ),
    );
  }
}
