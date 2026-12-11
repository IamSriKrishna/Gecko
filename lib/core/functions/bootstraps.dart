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
  const compileTimeApiBaseUrl = String.fromEnvironment('COINGECKO_BASE_URL');
  final apiBaseUrl = _environmentValue(
    compileTimeValue: compileTimeApiBaseUrl,
    environmentValue: dotenv.env['COINGECKO_BASE_URL'],
    defaultValue: 'https://api.coingecko.com',
    name: 'COINGECKO_BASE_URL',
  );
  const compileTimeMarketCurrency = String.fromEnvironment(
    'COINGECKO_MARKET_CURRENCY',
  );
  final marketCurrency = _environmentValue(
    compileTimeValue: compileTimeMarketCurrency,
    environmentValue: dotenv.env['COINGECKO_MARKET_CURRENCY'],
    defaultValue: 'usd',
    name: 'COINGECKO_MARKET_CURRENCY',
  ).toLowerCase();
  const compileTimeMarketPageSize = String.fromEnvironment(
    'COINGECKO_MARKET_PAGE_SIZE',
  );
  final marketPageSize = _positiveIntegerEnvironmentValue(
    compileTimeValue: compileTimeMarketPageSize,
    environmentValue: dotenv.env['COINGECKO_MARKET_PAGE_SIZE'],
    defaultValue: 50,
    name: 'COINGECKO_MARKET_PAGE_SIZE',
  );

  await initDependencies(
    apiKey: apiKey,
    apiBaseUrl: apiBaseUrl,
    marketCurrency: marketCurrency,
    marketPageSize: marketPageSize,
    preferences: preferences,
  );

  runApp(BlocProvider.value(value: themeCubit, child: const MyApp()));
}

String _environmentValue({
  required String compileTimeValue,
  required String? environmentValue,
  required String defaultValue,
  required String name,
}) {
  final value = compileTimeValue.isNotEmpty
      ? compileTimeValue
      : environmentValue?.trim().isNotEmpty == true
      ? environmentValue!.trim()
      : defaultValue;
  if (value.isEmpty) {
    throw FormatException('$name must not be empty.');
  }
  return value;
}

int _positiveIntegerEnvironmentValue({
  required String compileTimeValue,
  required String? environmentValue,
  required int defaultValue,
  required String name,
}) {
  final value = compileTimeValue.isNotEmpty
      ? compileTimeValue
      : environmentValue?.trim().isNotEmpty == true
      ? environmentValue!.trim()
      : null;
  if (value == null) return defaultValue;

  final parsed = int.tryParse(value);
  if (parsed == null || parsed <= 0) {
    throw FormatException('$name must be a positive integer.');
  }
  if (parsed > 250) {
    throw FormatException('$name must not exceed 250.');
  }
  return parsed;
}
