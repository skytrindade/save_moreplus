import 'package:flutter/material.dart';

class Goal {
  final String title;
  final double currentAmount;
  final double totalAmount;
  final String icon;
  final Color color;

  Goal({
    required this.title,
    required this.currentAmount,
    required this.totalAmount,
    required this.icon,
    required this.color,
  });
}