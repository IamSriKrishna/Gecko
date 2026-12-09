import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/feature/onboard/presentation/widgets/on_board_button.dart';
import 'package:gecko/feature/onboard/presentation/widgets/on_board_card.dart';
import 'package:gecko/feature/onboard/presentation/widgets/on_board_content.dart';
import 'package:gecko/feature/onboard/presentation/widgets/on_board_heading.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardScreen extends StatelessWidget {
  const OnBoardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20.r),
          child: Column(
            children: [
              OnBoardHeading(),
              OnBoardCard(),
              OnBoardContent(),
              OnBoardButton(),
            ],
          ),
        ),
      ),
    );
  }
}
