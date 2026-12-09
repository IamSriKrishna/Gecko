import 'package:gecko/core/di/home_injection.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  _initCore();
  initHomeDependencies();
}

void _initCore() {}
