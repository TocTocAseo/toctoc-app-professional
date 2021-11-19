import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/validate_code_page.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({Key? key}) : super(key: key);

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  var controllerEmail = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.dark_blue_300,
      body: SafeArea(
        child: Stack(
          children: <Widget>[
            Column(
              children: [
                Container(
                  color: CustomColors.dark_blue_300,
                  height: MediaQuery.of(context).size.height * 0.40,

                ),
                Expanded(
                  child: Container(
                    color: CustomColors.white_500,
                  ),
                ),
              ],
            ),

            SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.28,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          "assets/imgs/ic_logo.png",
                          width: 220,
                          fit: BoxFit.fill,
                        ),
                        const SizedBox(
                          height: 18,
                        ),
                      ],
                    ),
                  ),
                  Form(
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(23),
                          color: CustomColors.white,
                          boxShadow: [
                            BoxShadow(
                              color: CustomColors.white_800.withOpacity(0.5),
                              spreadRadius: 0.1,
                              blurRadius: 7,
                              offset: const Offset(0, 1),
                            )
                          ]),
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          const SizedBox(height: 25),
                          Text(
                            AppLocalizations.of(context)!.recoverPassword,
                            style: const TextStyle(
                                color: CustomColors.light_blue,
                                fontFamily: Fonts.fontSemiBold,
                                fontSize: 24),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            AppLocalizations.of(context)!.pleaseEmail,
                            style: const TextStyle(
                                color: CustomColors.dark_blue_300,
                                fontFamily: Fonts.fontMedium),
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 50),
                            height: 50,
                            child: inputTexField(
                                controllerEmail,
                                CupertinoIcons.mail,
                                CustomColors.dark_blue_300,
                                AppLocalizations.of(context)!.email),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: buttonCustom(
                                ()=>pushPageCustom(const ValidateCodePage()),
                                AppLocalizations.of(context)!.send,
                                CustomColors.dark_blue_300),
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            aapBarOnlyBack(context),
          ],
        ),
      ),
    );
  }
}
