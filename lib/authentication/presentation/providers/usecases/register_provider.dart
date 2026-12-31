import 'package:flix_id/authentication/domain/usecases/register.dart';
import 'package:flix_id/authentication/presentation/providers/repositories/authentication_provider.dart';
import 'package:flix_id/authentication/presentation/providers/repositories/user_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'register_provider.g.dart';

@riverpod
Register register(RegisterRef ref) => Register(
    authentication: ref.watch(authenticationProvider),
    userRepository: ref.watch(userRepositoryProvider));
