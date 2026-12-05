import 'package:flutter/material.dart';

class Room {
  final String name; // غرفة المعيشة
  final String status; // جلوس
  final String? since; // من 40 دقيقة (اختياري)
  final IconData icon;
  final bool isOnline;

  const Room({
    required this.name,
    required this.status,
    this.since,
    required this.icon,
    this.isOnline = true,
  });
}