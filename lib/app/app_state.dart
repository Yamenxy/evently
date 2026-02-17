import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/event.dart';

class AppState extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  String _languageCode = 'en';
  bool _firebaseReady = false;
  final List<Event> _events = [];
  final Set<String> _favorites = {};
  String _searchQuery = '';
  String _categoryFilter = 'all';

  static const List<String> categories = [
    'all',
    'sport',
    'birthday',
    'meeting',
    'bookClub',
    'art',
  ];

  ThemeMode get themeMode => _themeMode;
  String get languageCode => _languageCode;
  bool get isDark => _themeMode == ThemeMode.dark;
  bool get isRtl => _languageCode == 'ar';
  Locale get locale => Locale(_languageCode);
  bool get firebaseReady => _firebaseReady;
  String get searchQuery => _searchQuery;
  String get categoryFilter => _categoryFilter;

  List<Event> get events => List.unmodifiable(_events);
  Set<String> get favorites => _favorites;

  List<Event> get filteredEvents {
    final query = _searchQuery.trim().toLowerCase();
    return _events.where((event) {
      final matchesQuery =
          query.isEmpty ||
          event.title.toLowerCase().contains(query) ||
          event.description.toLowerCase().contains(query);
      final matchesCategory =
          _categoryFilter == 'all' || event.categoryId == _categoryFilter;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  List<Event> get favoriteEvents {
    final query = _searchQuery.trim().toLowerCase();
    return _events.where((event) {
      if (!_favorites.contains(event.id)) return false;
      final matchesQuery =
          query.isEmpty ||
          event.title.toLowerCase().contains(query) ||
          event.description.toLowerCase().contains(query);
      final matchesCategory =
          _categoryFilter == 'all' || event.categoryId == _categoryFilter;
      return matchesQuery && matchesCategory;
    }).toList();
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final themeValue = prefs.getString('themeMode');
    if (themeValue == 'dark') {
      _themeMode = ThemeMode.dark;
    } else if (themeValue == 'light') {
      _themeMode = ThemeMode.light;
    }
    _languageCode = prefs.getString('language') ?? 'en';
    _favorites
      ..clear()
      ..addAll(prefs.getStringList('favorites') ?? []);
    _categoryFilter = prefs.getString('categoryFilter') ?? 'all';
    if (!categories.contains(_categoryFilter)) {
      _categoryFilter = 'all';
    }

    final eventsJson = prefs.getString('events');
    _events.clear();
    if (eventsJson != null) {
      final decoded = jsonDecode(eventsJson) as List<dynamic>;
      _events.addAll(
        decoded.map((e) => Event.fromJson(e as Map<String, dynamic>)),
      );
    } else {
      _seedDefaultEvents();
    }
  }

  void setFirebaseReady(bool ready) {
    _firebaseReady = ready;
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    final themeValue = _themeMode == ThemeMode.dark ? 'dark' : 'light';
    await prefs.setString('themeMode', themeValue);
    await prefs.setString('language', _languageCode);
    await prefs.setStringList('favorites', _favorites.toList());
    await prefs.setString('categoryFilter', _categoryFilter);
    await prefs.setString(
      'events',
      jsonEncode(_events.map((e) => e.toJson()).toList()),
    );
  }

  void toggleTheme() {
    _themeMode = isDark ? ThemeMode.light : ThemeMode.dark;
    _save();
    notifyListeners();
  }

  void setTheme(ThemeMode mode) {
    _themeMode = mode;
    _save();
    notifyListeners();
  }

  void setLanguage(String code) {
    if (code == _languageCode) return;
    _languageCode = code;
    _save();
    notifyListeners();
  }

  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void setCategoryFilter(String value) {
    _categoryFilter = value;
    _save();
    notifyListeners();
  }

  void toggleFavorite(String eventId) {
    if (_favorites.contains(eventId)) {
      _favorites.remove(eventId);
    } else {
      _favorites.add(eventId);
    }
    _save();
    notifyListeners();
  }

  void addEvent(Event event) {
    _events.insert(0, event);
    _save();
    notifyListeners();
  }

  void updateEvent(Event updated) {
    final index = _events.indexWhere((e) => e.id == updated.id);
    if (index == -1) return;
    _events[index] = updated;
    _save();
    notifyListeners();
  }

  void deleteEvent(String eventId) {
    _events.removeWhere((e) => e.id == eventId);
    _favorites.remove(eventId);
    _save();
    notifyListeners();
  }

  void _seedDefaultEvents() {
    final now = DateTime.now();
    _events.addAll([
      Event(
        id: 'e1',
        title: 'Birthday',
        description: 'This is a Birthday Party',
        categoryId: 'birthday',
        dateTime: DateTime(now.year, 1, 21, 12, 0),
        location: 'Downtown Hall',
      ),
      Event(
        id: 'e2',
        title: 'Meeting',
        description: 'Meeting for updating the development method',
        categoryId: 'meeting',
        dateTime: DateTime(now.year, 1, 22, 14, 0),
        location: 'Office 12B',
      ),
      Event(
        id: 'e3',
        title: 'Exhibition',
        description: 'Discover unique exhibitions and talents',
        categoryId: 'art',
        dateTime: DateTime(now.year, 1, 23, 18, 0),
        location: 'City Gallery',
      ),
    ]);
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required super.notifier,
    required super.child,
  });

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    if (scope == null) {
      throw FlutterError('AppStateScope not found in widget tree');
    }
    return scope.notifier!;
  }
}
