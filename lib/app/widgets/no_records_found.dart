import 'package:flutter/material.dart';

class NoRecordsFound extends StatelessWidget {
  final String message;
  final IconData icon;
  final double iconSize;

  const NoRecordsFound({
     Key? key,
    this.message = "No Records Found",
    this.icon = Icons.inbox_outlined,
    this.iconSize = 80,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: iconSize,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 12),
          Text(
            message,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
