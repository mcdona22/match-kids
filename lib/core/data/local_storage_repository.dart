import 'dart:convert';

import 'package:loggy/loggy.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract interface class Serializable {
  Map<String, dynamic> toJson();
}

class LocalStorageRepository<T extends Serializable> with UiLoggy {
  LocalStorageRepository({
    required SharedPreferences preferences,
    required T defaultObject,
    required String key,
    required T Function(Map<String, dynamic> json) fromJson,
  })  : _preferences = preferences,
        _defaultObject = defaultObject,
        _key = key,
        _fromJson = fromJson;

  final SharedPreferences _preferences;
  final String _key;
  final T Function(Map<String, dynamic> json) _fromJson;
  final T _defaultObject;

  // T get defaultObject => _defaultObject;

  T load() {
    loggy.debug('Loading from local storage using $_key');
    final rawJson = _preferences.getString(_key);
    if (rawJson != null && rawJson.isNotEmpty) {
      loggy.debug('Stored date found : $rawJson');
      try {
        return _fromJson(jsonDecode(rawJson));
      } catch (e) {
        loggy.error(
            'Something not right with the json.  Using defaults', rawJson);
        _writePreferences(_defaultObject);
        return _defaultObject;
      }
    } else {
      loggy.debug('no stored data found - using defaults');
      _writePreferences(_defaultObject);
      return _defaultObject;
    }
  }

  void save(T state) => _writePreferences(state);

  void clear() => _preferences.remove(_key);

  void _writePreferences(T state) {
    loggy.debug('persisting session preferences : $state');
    _preferences.setString(_key, jsonEncode((state).toJson()));
  }
}
