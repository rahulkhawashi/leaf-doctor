// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 1;

  @override
  User read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return User(
      userId: fields[0] as String,
      username: fields[1] as String,
      email: fields[2] as String,
      password: fields[3] as String,
      createdAt: fields[4] as DateTime,
    )
      ..lastLogin = fields[5] as DateTime
      ..totalPredictions = fields[6] as int;
  }

  @override
  void write(BinaryWriter writer, User obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.userId)
      ..writeByte(1)
      ..write(obj.username)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.password)
      ..writeByte(4)
      ..write(obj.createdAt)
      ..writeByte(5)
      ..write(obj.lastLogin)
      ..writeByte(6)
      ..write(obj.totalPredictions);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UserAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class PredictionHistoryAdapter extends TypeAdapter<PredictionHistory> {
  @override
  final int typeId = 2;

  @override
  PredictionHistory read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return PredictionHistory(
      predictionId: fields[0] as String,
      userId: fields[1] as String,
      cropType: fields[2] as String,
      disease: fields[3] as String,
      confidence: fields[4] as double,
      imagePath: fields[5] as String,
      predictionDate: fields[6] as DateTime,
      possibleCause: fields[7] as String,
      possibleSolution: fields[8] as String,
    );
  }

  @override
  void write(BinaryWriter writer, PredictionHistory obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.predictionId)
      ..writeByte(1)
      ..write(obj.userId)
      ..writeByte(2)
      ..write(obj.cropType)
      ..writeByte(3)
      ..write(obj.disease)
      ..writeByte(4)
      ..write(obj.confidence)
      ..writeByte(5)
      ..write(obj.imagePath)
      ..writeByte(6)
      ..write(obj.predictionDate)
      ..writeByte(7)
      ..write(obj.possibleCause)
      ..writeByte(8)
      ..write(obj.possibleSolution);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PredictionHistoryAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
