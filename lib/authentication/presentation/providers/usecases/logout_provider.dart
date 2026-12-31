import 'package:flix_id/authentication/domain/usecases/logout.dart';
import 'package:flix_id/authentication/presentation/providers/repositories/authentication_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'logout_provider.g.dart';

@riverpod
Logout logout(LogoutRef ref) =>
    Logout(authentication: ref.watch(authenticationProvider));
