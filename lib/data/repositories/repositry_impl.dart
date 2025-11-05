import 'package:dartz/dartz.dart';

import 'package:task_app/core/errors/failure.dart';
import 'package:task_app/data/datasources/remote_data_source.dart';
import 'package:task_app/domain/entities/user_entity.dart';
import 'package:task_app/domain/repositories/repositry.dart';

class RepositryImpl extends Repositry {
  RemoteDataSource remoteDataSource;
  RepositryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, User>> getData() {
    // TODO: implement getData
    throw UnimplementedError();
  }
}
