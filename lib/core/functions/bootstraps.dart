import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:gecko/app.dart';
import 'package:gecko/core/bloc/theme_bloc.dart';
import 'package:gecko/core/di/injection_container.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env', isOptional: true);

  final preferences = await SharedPreferences.getInstance();

  final themeCubit = ThemeBloc(preferences);

  await themeCubit.loadTheme();

  const compileTimeApiKey = String.fromEnvironment('COINGECKO_DEMO_API_KEY');
  final apiKey = compileTimeApiKey.isNotEmpty
      ? compileTimeApiKey
      : dotenv.env['COINGECKO_DEMO_API_KEY'] ?? '';
  await initDependencies(apiKey: apiKey, preferences: preferences);

  runApp(BlocProvider.value(value: themeCubit, child: const MyApp()));
}
