import 'package:dev_essentials/dev_essentials.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mytravaly_hotel_search/routes/app_router.dart';

import 'buttons/common_button.dart';

class Error404View extends StatelessWidget {
  const Error404View({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 50,
        children: [_buildBackToHomeButton(context)],
      ),
    );
  }

  Widget _buildBackToHomeButton(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        const Text('Page Not Found', textAlign: TextAlign.center),
        const Text(
          'Sorry, the page you’re looking for does not exist or has been moved\nplease go back to the home page',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        Center(
          child: CommonButton(
            text: 'Back to home',
            onPressed: () async {
              context.go(Routes.login);
            },

            textColor: Colors.white,
            radius: 500,
            width: 320,
            height: 52,
          ),
        ),
      ],
    );
  }
}
