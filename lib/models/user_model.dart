import 'package:hive/hive.dart';

part 'user_model.g.dart';

@HiveType(typeId: 1)
class User extends HiveObject {
  @HiveField(0)
  final String userId;

  @HiveField(1)
  final String username;

  @HiveField(2)
  final String email;

  @HiveField(3)
  final String password;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  late DateTime lastLogin;

  @HiveField(6)
  late int totalPredictions;

  User({
    required this.userId,
    required this.username,
    required this.email,
    required this.password,
    required this.createdAt,
  }) {
    lastLogin = DateTime.now();
    totalPredictions = 0;
  }
}

@HiveType(typeId: 2)
class PredictionHistory extends HiveObject {
  @HiveField(0)
  final String predictionId;

  @HiveField(1)
  final String userId;

  @HiveField(2)
  final String cropType;

  @HiveField(3)
  final String disease;

  @HiveField(4)
  final double confidence;

  @HiveField(5)
  final String imagePath;

  @HiveField(6)
  final DateTime predictionDate;

  @HiveField(7)
  final String possibleCause;

  @HiveField(8)
  final String possibleSolution;

  PredictionHistory({
    required this.predictionId,
    required this.userId,
    required this.cropType,
    required this.disease,
    required this.confidence,
    required this.imagePath,
    required this.predictionDate,
    required this.possibleCause,
    required this.possibleSolution,
  });
}
