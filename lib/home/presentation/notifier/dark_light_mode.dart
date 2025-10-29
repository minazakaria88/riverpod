import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'dark_light_mode.g.dart';

@Riverpod(keepAlive: true)
class LightOrDarkNotifier extends _$LightOrDarkNotifier {
  @override
  bool build() {
    return false;
  }

  void toggleMode() {
    state = !state;
  }
}
