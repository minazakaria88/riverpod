import 'package:osolutions_riverpod/login/data/repositories/login_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'login_notifier.g.dart';

@riverpod
class LoginNotifier extends _$LoginNotifier {
  late final LoginRepo loginRepo;
  @override
  FutureOr build() {
    loginRepo = ref.read(loginRepositoryProvider);
  }

  Future<void> login({required String email, required String password}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => loginRepo.login(email: email, password: password),
    );
  }


  Future<void> register({required String email, required String password, required String name}) async
  {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => loginRepo.register(email: email, password: password, name: name),
    );
  }


}
