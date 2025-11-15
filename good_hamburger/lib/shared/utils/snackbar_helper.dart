import 'package:flutter/material.dart';

enum SnackBarType { success, error, info }

void showAppSnackBar(
  BuildContext context,
  String message, {
  SnackBarType type = SnackBarType.info,
}) {
  final colorScheme = Theme.of(context).colorScheme;

  const Color backgroundColor = Color(0xFFF5EFE6); 

  Color iconColor;
  IconData iconData;

  switch (type) {
    case SnackBarType.success:
      iconColor = Colors.green[800]!;
      iconData = Icons.check_circle; 
      break;
    case SnackBarType.error:
      iconColor = colorScheme.error;
      iconData = Icons.error; 
      break;
    case SnackBarType.info:
    iconColor = colorScheme.secondary;
      iconData = Icons.info;
      break;
  }

  final Color textColor = Colors.grey[900]!;

  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Row(
        children: [

          Icon(iconData, color: iconColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
          
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w500, 
              ),
            ),
          ),
        ],
      ),
      backgroundColor: backgroundColor, 
      behavior: SnackBarBehavior.floating,
      margin: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      elevation: 4.0,
      duration: const Duration(seconds: 2),
    ),
  );
}