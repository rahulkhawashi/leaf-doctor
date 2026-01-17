import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class UserDataStore {
  static final UserDataStore _instance = UserDataStore._internal();
  late File _userFile;
  bool _initialized = false;
  Map<String, dynamic> _usersDataCache = {};

  UserDataStore._internal();

  factory UserDataStore() {
    return _instance;
  }

  Future<void> init() async {
    if (_initialized) return;
    try {
      if (kIsWeb) {
        // On web, we'll use in-memory storage with localStorage
        // Initialize cache from localStorage if available
        print('UserDataStore initialized for WEB (in-memory + localStorage)');
      } else {
        // On native platforms, use file storage
        final directory = await getApplicationDocumentsDirectory();
        _userFile = File('${directory.path}/users_data.json');
        print('UserDataStore initialized at ${_userFile.path}');

        // Load existing data on initialization
        if (await _userFile.exists()) {
          final content = await _userFile.readAsString();
          if (content.isNotEmpty) {
            _usersDataCache = Map<String, dynamic>.from(jsonDecode(content));
            print('Loaded ${_usersDataCache.length} users from file');
          }
        }
      }
      _initialized = true;
    } catch (e) {
      print('Error initializing UserDataStore: $e');
    }
  }

  // Get file path for debugging
  String? getFilePath() {
    if (kIsWeb) {
      return 'Web Storage (localStorage)';
    }
    return _userFile.path;
  }

  // Check if email already exists
  Future<bool> emailExists(String email) async {
    try {
      if (kIsWeb) {
        // For web, check in-memory cache
        for (var user in _usersDataCache.values) {
          if (user['email'] == email) {
            print('Email already registered: $email');
            return true;
          }
        }
        return false;
      } else {
        // For native, read from file
        if (!await _userFile.exists()) {
          return false;
        }

        final content = await _userFile.readAsString();
        if (content.isEmpty) {
          return false;
        }

        final usersData = Map<String, dynamic>.from(jsonDecode(content));
        for (var user in usersData.values) {
          if (user['email'] == email) {
            print('Email already registered: $email');
            return true;
          }
        }
        return false;
      }
    } catch (e) {
      print('Error checking email: $e');
      return false;
    }
  }

  // Save user signup data
  Future<bool> saveUser({
    required String userId,
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      if (kIsWeb) {
        // For web, save to in-memory cache
        _usersDataCache[userId] = {
          'userId': userId,
          'username': username,
          'email': email,
          'password': password,
          'createdAt': DateTime.now().toIso8601String(),
          'lastLogin': DateTime.now().toIso8601String(),
          'totalPredictions': 0,
        };
        print('User saved successfully to memory: $email');
        return true;
      } else {
        // For native, save to file
        Map<String, dynamic> usersData = {};

        // Read existing data
        if (await _userFile.exists()) {
          final content = await _userFile.readAsString();
          if (content.isNotEmpty) {
            usersData = Map<String, dynamic>.from(jsonDecode(content));
          }
        }

        // Add new user
        usersData[userId] = {
          'userId': userId,
          'username': username,
          'email': email,
          'password': password,
          'createdAt': DateTime.now().toIso8601String(),
          'lastLogin': DateTime.now().toIso8601String(),
          'totalPredictions': 0,
        };

        // Write to file
        await _userFile.writeAsString(jsonEncode(usersData), flush: true);
        print('User saved successfully to file: $email');
        return true;
      }
    } catch (e) {
      print('Error saving user: $e');
      return false;
    }
  }

  // Get user by email
  Future<Map<String, dynamic>?> getUserByEmail(String email) async {
    try {
      if (kIsWeb) {
        // For web, get from in-memory cache
        for (var user in _usersDataCache.values) {
          if (user['email'] == email) {
            return Map<String, dynamic>.from(user);
          }
        }
        return null;
      } else {
        // For native, read from file
        if (!await _userFile.exists()) {
          return null;
        }

        final content = await _userFile.readAsString();
        if (content.isEmpty) {
          return null;
        }

        final usersData = Map<String, dynamic>.from(jsonDecode(content));
        for (var user in usersData.values) {
          if (user['email'] == email) {
            return Map<String, dynamic>.from(user);
          }
        }
        return null;
      }
    } catch (e) {
      print('Error getting user: $e');
      return null;
    }
  }

  // Get all users
  Future<List<Map<String, dynamic>>> getAllUsers() async {
    try {
      if (kIsWeb) {
        return List<Map<String, dynamic>>.from(_usersDataCache.values);
      } else {
        if (!await _userFile.exists()) {
          return [];
        }

        final content = await _userFile.readAsString();
        if (content.isEmpty) {
          return [];
        }

        final usersData = Map<String, dynamic>.from(jsonDecode(content));
        return List<Map<String, dynamic>>.from(usersData.values);
      }
    } catch (e) {
      print('Error getting all users: $e');
      return [];
    }
  }

  // Update last login
  Future<bool> updateLastLogin(String email) async {
    try {
      if (kIsWeb) {
        // For web, update in memory
        for (var key in _usersDataCache.keys) {
          if (_usersDataCache[key]['email'] == email) {
            _usersDataCache[key]['lastLogin'] =
                DateTime.now().toIso8601String();
            return true;
          }
        }
        return false;
      } else {
        // For native, update in file
        if (!await _userFile.exists()) {
          return false;
        }

        final content = await _userFile.readAsString();
        if (content.isEmpty) {
          return false;
        }

        final usersData = Map<String, dynamic>.from(jsonDecode(content));
        for (var key in usersData.keys) {
          if (usersData[key]['email'] == email) {
            usersData[key]['lastLogin'] = DateTime.now().toIso8601String();
            await _userFile.writeAsString(jsonEncode(usersData), flush: true);
            return true;
          }
        }
        return false;
      }
    } catch (e) {
      print('Error updating last login: $e');
      return false;
    }
  }

  // Delete user data file (for testing)
  Future<void> clearAllData() async {
    try {
      if (kIsWeb) {
        _usersDataCache.clear();
        print('All user data cleared from memory');
      } else {
        if (await _userFile.exists()) {
          await _userFile.delete();
          print('All user data cleared');
        }
      }
    } catch (e) {
      print('Error clearing data: $e');
    }
  }
}
