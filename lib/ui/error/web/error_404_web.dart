import 'package:all_concepts_practice/framework/util/extension/context_extension.dart';
import 'package:all_concepts_practice/framework/util/session.dart';
import 'package:all_concepts_practice/ui/util/app_enum.dart';
import 'package:all_concepts_practice/ui/util/theme/text_style.dart';
import 'package:all_concepts_practice/ui/util/widgets/common_button.dart';
import 'package:all_concepts_practice/ui/util/widgets/common_text.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ErrorWeb extends ConsumerStatefulWidget {
  final ErrorType? errorType;

  const ErrorWeb({super.key, this.errorType = ErrorType.error404});

  @override
  ConsumerState<ErrorWeb> createState() => _ErrorWebState();
}

class _ErrorWebState extends ConsumerState<ErrorWeb> {
  String errorAsset = 'assets/svgs/error_svg.svg';
  String buttonText = '';
  String title = 'LocaleKeys.keyDeniedActionTitle.localized';
  String subTitle = 'LocaleKeys.keyDeniedActionSubtitle.localized';

  @override
  void initState() {
    super.initState();
    print('Session.userAccessToken ${Session.userAccessToken}');
    print('Session.userAccessToken ${widget.errorType}');

    switch (widget.errorType) {
      case ErrorType.error403:
        buttonText = 'keyBackToLogin';
        break;
      case ErrorType.error404:
        if (Session.userAccessToken.isNotEmpty ||
            Session.userAccessToken != '') {
          buttonText = 'LocaleKeys.keyBackToHome.localized';
        } else {
          buttonText = 'LocaleKeys.keyBackToLogin.localized';
          title = 'LocaleKeys.keyLoginActionTitle.localized';
          subTitle = 'LocaleKeys.keyLoginActionSubtitle.localized';
        }
        break;
      case ErrorType.noInternet:
        buttonText = 'LocaleKeys.keyRefresh.localized';
      default:
        buttonText = 'LocaleKeys.keyBackToHome.localized';
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: context.height * 0.16,
              width: context.height * 0.16,
              child: Image.asset(errorAsset),
            ),
            SizedBox(height: context.height * 0.024),

            CommonText(
              title: title,
              style: TextStyles.bold.copyWith(fontSize: 24,)
                ,clrFont: Colors.white
            ),
            SizedBox(height: context.height * 0.01),
            CommonText(
              title: subTitle,
              style: TextStyles.regular.copyWith(fontSize: 16),clrFont: Colors.white,
            ),
            SizedBox(height: context.height * 0.024),
            CommonButton(
              width: context.width * 0.20,
              height: context.height * 0.058,
              buttonText: buttonText,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
