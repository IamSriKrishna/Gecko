import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/app.dart';
import 'package:gecko/core/bloc/theme_bloc.dart';
import 'package:gecko/core/di/injection_container.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = await SharedPreferences.getInstance();

  final themeCubit = ThemeBloc(preferences);

  await themeCubit.loadTheme();

  await initDependencies();

  runApp(BlocProvider.value(value: themeCubit, child: const MyApp()));
}
