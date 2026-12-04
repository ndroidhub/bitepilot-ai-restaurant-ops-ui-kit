import 'package:flutter/material.dart';

class ScreenSpec {
  const ScreenSpec({
    required this.id,
    required this.moduleId,
    required this.index,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.builder,
  });

  final String id;
  final String moduleId;
  final int index;
  final String title;
  final String subtitle;
  final String category;
  final WidgetBuilder builder;

  bool get isFreeSample => index <= 50;
}
