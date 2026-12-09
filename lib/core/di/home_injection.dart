import 'package:gecko/core/di/injection_container.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';

void initHomeDependencies() {
  sl.registerFactory<DashboardBloc>(() => DashboardBloc());
}
