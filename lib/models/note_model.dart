

import 'dart:ui';

import 'package:hive/hive.dart';

part "note_model.g.dart";

@HiveType(typeId: 0)
class NoteModel {
  @HiveField(0)
  final String title;

  @HiveField(1)
  final String description;

  @HiveField(2)
   final int theme;

  @HiveField(3)
  final DateTime dateTimeAt;

  @HiveField(4)
   final String id;

  NoteModel({
    required this.title,
    required this.id,
    required this.description,
    required this.theme,
    required this.dateTimeAt,
  });

  Color get themes => Color(theme);
}
