import 'package:flix_id/authentication/domain/usecases/login.dart';
import 'package:flix_id/authentication/presentation/providers/repositories/authentication_provider.dart';
import 'package:flix_id/authentication/presentation/providers/repositories/user_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_provider.g.dart';

@riverpod
Login login(LoginRef ref) => Login(
      authentication: ref.watch(authenticationProvider),
      repository: ref.watch(userRepositoryProvider),
    );
