import 'package:flutter/widgets.dart';
import 'package:gecko/feature/home/presentation/screens/dashboard.dart';
import 'package:hint_kit/hint_kit.dart';

class DashboardInit extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardInit> createState() => _DashboardInitState();
}

class _DashboardInitState extends State<DashboardInit> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Tour.read(context).start('onboarding', resume: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Dashboard();
  }
}
