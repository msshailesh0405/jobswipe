import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {

  final IconData icon;

  final Color color;

  final VoidCallback onPressed;

  const ActionButton({
    super.key,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {

    return InkWell(

      borderRadius: BorderRadius.circular(100),

      onTap: onPressed,

      child: Container(

        width: 70,

        height: 70,

        decoration: BoxDecoration(

          shape: BoxShape.circle,

          color: color.withOpacity(.12),

        ),

        child: Icon(
          icon,
          color: color,
          size: 34,
        ),
      ),
    );
  }
}