import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/bloc/theme_bloc.dart';
import 'package:gecko/core/bloc/theme_state.dart';
import 'package:gecko/core/router/app_router.dart';
import 'package:gecko/core/theme/dark_theme.dart';
import 'package:gecko/core/theme/light_theme.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            return MaterialApp.router(
              debugShowCheckedModeBanner: false,
              title: 'Xitra',
              theme: LightTheme.theme,
              darkTheme: DarkTheme.theme,
              themeMode: state.themeMode,
              routerConfig: AppRouter.router,
            );
          },
        );
      },
    );
  }
}
