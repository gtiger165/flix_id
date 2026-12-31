import 'package:flix_id/authentication/data/repositories/authentication.dart';
import 'package:flix_id/authentication/data/repositories/user_repository.dart';
import 'package:flix_id/authentication/domain/entities/user.dart';
import 'package:flix_id/authentication/domain/usecases/register_param.dart';

import '../../../domain/entities/result/result.dart';
import '../../../domain/usecases/usecase.dart';

class Register implements UseCase<Result<User>, RegisterParam> {
  final Authentication _authentication;
  final UserRepository _userRepository;

  Register(
      {required Authentication authentication,
      required UserRepository userRepository})
      : _authentication = authentication,
        _userRepository = userRepository;

  @override
  Future<Result<User>> call(RegisterParam params) async {
    final uidResult = await _authentication.register(
        email: params.email, password: params.password);

    if (uidResult.isFailed) {
      return Result.failed(uidResult.errorMessage!);
    }

    final userResult = await _userRepository.createUser(
      uid: uidResult.resultValue!,
      email: params.email,
      name: params.name,
      photoUrl: params.photoUrl,
    );

    if (userResult.isFailed) {
      return Result.failed(userResult.errorMessage!);
    }

    return Result.success(userResult.resultValue!);
  }
}
