import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/lesson.dart';
import '../models/task_item.dart';
import '../models/note_item.dart';

class StorageService {
  static late SharedPreferences _prefs;
  static const lessonsKey = 'lessons';
  static const tasksKey = 'tasks';
  static const notesKey = 'notes';
  static const themeKey = 'theme_mode';
  static const languageKey = 'language_code';

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static List<Lesson> loadLessons() {
    final list = _prefs.getStringList(lessonsKey) ?? <String>[];
    return list.map((e) => Lesson.fromMap(jsonDecode(e))).toList();
  }

  static Future<void> saveLessons(List<Lesson> items) async {
    await _prefs.setStringList(
      lessonsKey,
      items.map((e) => jsonEncode(e.toMap())).toList(),
    );
  }

  static List<TaskItem> loadTasks() {
    final list = _prefs.getStringList(tasksKey) ?? <String>[];
    return list.map((e) => TaskItem.fromMap(jsonDecode(e))).toList();
  }

  static Future<void> saveTasks(List<TaskItem> items) async {
    await _prefs.setStringList(
      tasksKey,
      items.map((e) => jsonEncode(e.toMap())).toList(),
    );
  }

  static List<NoteItem> loadNotes() {
    final list = _prefs.getStringList(notesKey) ?? <String>[];
    return list.map((e) => NoteItem.fromMap(jsonDecode(e))).toList();
  }

  static Future<void> saveNotes(List<NoteItem> items) async {
    await _prefs.setStringList(
      notesKey,
      items.map((e) => jsonEncode(e.toMap())).toList(),
    );
  }

  static ThemeMode loadThemeMode() {
    return (_prefs.getString(themeKey) ?? 'light') == 'dark'
        ? ThemeMode.dark
        : ThemeMode.light;
  }

  static Future<void> saveThemeMode(ThemeMode mode) async {
    await _prefs.setString(themeKey, mode == ThemeMode.dark ? 'dark' : 'light');
  }

  static String loadLanguage() => _prefs.getString(languageKey) ?? 'ar';

  static Future<void> saveLanguage(String code) async {
    await _prefs.setString(languageKey, code);
  }
}
