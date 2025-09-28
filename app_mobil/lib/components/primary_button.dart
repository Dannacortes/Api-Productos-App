import 'package:flutter/material.dart';

class PrimaryButton extends StatefulWidget {
  PrimaryButton({
    Key? key,
    required this.onPressed,
    required this.title,
    this.verticalPadding = 16,
  }) : super(key: key);
  final VoidCallback onPressed;
  final String title;
  final double verticalPadding;
  @override
  _PrimaryButtonState createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: widget.onPressed,
      child: Text(widget.title),
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        padding: EdgeInsets.symmetric(vertical: widget.verticalPadding),
      ),
    );
  }
}
