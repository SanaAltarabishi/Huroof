import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entities/child.dart';
import '../entities/parent.dart';

abstract class AuthRepository {
  //  POST /api/register/ | email, password
    Future<Either<Failure, Parent>> registerParent({
    required String email,
    required String password,
  });

  // POST /api/login/ | email, password -> token + قائمة الأطفال
  Future<Either<Failure, Parent>> loginParent({
    required String email,
    required String password,
  });

  // POST /api/child/create/ | name, age, avatarCode
  Future<Either<Failure, Child>> createChild({
    required String name,
    required int age,
    required String avatarCode,
  });
}

