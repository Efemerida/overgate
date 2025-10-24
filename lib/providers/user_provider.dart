import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:overgate/data/repository/user_repository.dart';
import 'package:overgate/domain/models/user.dart';

var userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository();
});

var userProvider = FutureProvider<User>((ref) {
  return ref.watch(userRepositoryProvider).getUser();
});