import 'package:flutter/material.dart';

class SwipeController extends ChangeNotifier {
  VoidCallback? _left;
  VoidCallback? _right;

  void register({
    required VoidCallback left,
    required VoidCallback right,
  }) {
    _left = left;
    _right = right;
  }

  void swipeLeft() => _left?.call();

  void swipeRight() => _right?.call();
}