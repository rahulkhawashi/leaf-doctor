import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/user_model.dart';
import 'user_data_store.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  late Box<User> userBox;
  late Box<PredictionHistory> historyBox;
  late UserDataStore userDataStore;
  User? _currentUser;

  AuthService._internal();

  factory AuthService() {
    return _instance;
  }

  Future<void> init() async {
    try {
      // Initialize Hive boxes
      userBox = Hive.box<User>('users');
      historyBox = Hive.box<PredictionHistory>('predictions');

      // Initialize UserDataStore (file-based storage)
      userDataStore = UserDataStore();
      await userDataStore.init();

      print('Auth Service Initialized');
    } catch (e) {
      print('Error initializing Auth Service: $e');
    }
  }

  // Sign Up
  Future<bool> signUp({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      // Check if email already exists first
      final emailAlreadyExists = await userDataStore.emailExists(email);
      if (emailAlreadyExists) {
        print('Sign up failed: Email already registered - $email');
        return false;
      }

      const uuid = Uuid();
      final userId = uuid.v4();

      // Create new user
      final newUser = User(
        userId: userId,
        username: username,
        email: email,
        password: password,
        createdAt: DateTime.now(),
      );

      // Save to JSON file (primary storage)
      final fileSaved = await userDataStore.saveUser(
        userId: userId,
        username: username,
        email: email,
        password: password,
      );

      if (fileSaved) {
        // Also save to Hive as backup
        try {
          await userBox.add(newUser);
        } catch (e) {
          print('Warning: Could not save to Hive: $e');
        }

        _currentUser = newUser;
        print('User registered successfully: $email');
        return true;
      } else {
        print('Sign up failed: Could not save user data');
        return false;
      }
    } catch (e) {
      print('Sign up error: $e');
      return false;
    }
  }

  // Login
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    try {
      // Try to get user from JSON file first
      final userData = await userDataStore.getUserByEmail(email);

      if (userData != null && userData['password'] == password) {
        // Update last login in file
        await userDataStore.updateLastLogin(email);

        // Create user object from stored data
        final user = User(
          userId: userData['userId'],
          username: userData['username'],
          email: userData['email'],
          password: userData['password'],
          createdAt: DateTime.parse(userData['createdAt']),
        );
        user.lastLogin = DateTime.now();

        _currentUser = user;
        print('Login successful for: $email');
        return true;
      }

      print('Invalid email or password');
      return false;
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    _currentUser = null;
  }

  // Get current user
  User? getCurrentUser() {
    return _currentUser;
  }

  // Check if user is logged in
  bool isLoggedIn() {
    return _currentUser != null;
  }

  // Add prediction to history
  Future<void> addPrediction({
    required String cropType,
    required String disease,
    required double confidence,
    required String imagePath,
    required String possibleCause,
    required String possibleSolution,
  }) async {
    try {
      if (_currentUser == null) return;

      const uuid = Uuid();
      final prediction = PredictionHistory(
        predictionId: uuid.v4(),
        userId: _currentUser!.userId,
        cropType: cropType,
        disease: disease,
        confidence: confidence,
        imagePath: imagePath,
        predictionDate: DateTime.now(),
        possibleCause: possibleCause,
        possibleSolution: possibleSolution,
      );

      await historyBox.add(prediction);

      // Update user's total predictions
      _currentUser!.totalPredictions++;
      await _currentUser!.save();

      print('Prediction added to history');
    } catch (e) {
      print('Error adding prediction: $e');
    }
  }

  // Get user prediction history
  List<PredictionHistory> getUserHistory() {
    try {
      if (_currentUser == null) return [];

      final predictions = historyBox.values
          .where((p) => p.userId == _currentUser!.userId)
          .toList();

      // Sort by date (newest first)
      predictions.sort((a, b) => b.predictionDate.compareTo(a.predictionDate));
      return predictions;
    } catch (e) {
      print('Error getting history: $e');
      return [];
    }
  }

  // Clear prediction history for user
  Future<void> clearHistory() async {
    try {
      if (_currentUser == null) return;

      final keysToDelete = <dynamic>[];
      for (var entry in historyBox.toMap().entries) {
        if (entry.value.userId == _currentUser!.userId) {
          keysToDelete.add(entry.key);
        }
      }

      await historyBox.deleteAll(keysToDelete);
      _currentUser!.totalPredictions = 0;
      await _currentUser!.save();

      print('Prediction history cleared');
    } catch (e) {
      print('Error clearing history: $e');
    }
  }

  // Get user statistics
  Map<String, int> getUserStatistics() {
    try {
      if (_currentUser == null) return {};

      final predictions = getUserHistory();
      final diseaseCount = <String, int>{};
      final cropCount = <String, int>{};

      for (var prediction in predictions) {
        diseaseCount[prediction.disease] =
            (diseaseCount[prediction.disease] ?? 0) + 1;
        cropCount[prediction.cropType] =
            (cropCount[prediction.cropType] ?? 0) + 1;
      }

      return {
        'totalPredictions': predictions.length,
        'uniqueDiseases': diseaseCount.length,
        'uniqueCrops': cropCount.length,
      };
    } catch (e) {
      print('Error getting statistics: $e');
      return {};
    }
  }
}
