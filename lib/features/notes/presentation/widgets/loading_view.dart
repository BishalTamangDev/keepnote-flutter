import 'package:flutter/material.dart';
import 'package:keepnote/shared/widgets/custom_text_widget.dart';
import 'package:lottie/lottie.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Lottie.asset('assets/animations/loading.json', width: 75.0),
          const CustomTextWidget(text: 'Fetching Your Notes', opacity: 0.7),
        ],
      ),
    );
  }
}
