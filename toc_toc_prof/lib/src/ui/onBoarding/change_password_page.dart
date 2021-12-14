import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/login.dart';
import 'package:toc_toc_prof/src/ui/widgets/loading_progress.dart';

import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class ChangePasswordPage extends StatefulWidget {
  final String email;
  const ChangePasswordPage({Key? key, required this.email}) : super(key: key);

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _controllerPassword = TextEditingController();
  final _controllerPasswordRepeat = TextEditingController();
  String msgError = '';
  final providerOnBoarding = Get.find<ProviderOnBoarding>();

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
                          const SizedBox(height: 20),
                          Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              AppLocalizations.of(context)!.password,
                              style: const TextStyle(color: CustomColors.dark_blue_300, fontFamily: Fonts.fontBook),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            height: 50,
                            child: Obx(()=> inputTexFieldPwd(_controllerPassword, providerOnBoarding.isViewPWD.value, (){
                              providerOnBoarding.isViewPWD.value =!providerOnBoarding.isViewPWD.value;
                            }, Strings.hintPwd)),
                          ),
                          const SizedBox(height: 5),
                          Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            child: const Text(
                              Strings.hintConfirmPwd,
                              style: TextStyle(color: CustomColors.dark_blue_300, fontFamily: Fonts.fontBook),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            height: 50,
                            child: Obx(()=> inputTexFieldPwd(_controllerPasswordRepeat,providerOnBoarding.isViewPWD.value, (){
                                providerOnBoarding.isViewPWD.value =!providerOnBoarding.isViewPWD.value;
                              }, Strings.hintPwd),
                            ),
                          ),
                          Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.symmetric(horizontal: 17),
                            child: const Text(
                              Strings.regexPwd,
                              style: TextStyle(color: CustomColors.dark_blue_300, fontFamily: Fonts.fontBook,fontSize: 11),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: buttonCustom(
                                    ()=>callChangePWD(),
                                Strings.accept,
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
            Obx(()=> Visibility(
                visible: providerOnBoarding.isLoading.value,
                child: const LoadingProgress()))
          ],
        ),
      ),
    );
  }

  void callChangePWD(){
    if(validateFields()){
     actionChangePassword();
    }else{
      showSnackBarError(msgError);
    }
  }

  bool validateFields(){
    if(_controllerPassword.text.isEmpty){
      msgError = Strings.emptyPwdNew;
      return false;
    }else if(_controllerPasswordRepeat.text.isEmpty){
      msgError = Strings.emptyPwdRepeat;
      return false;
    }else if(_controllerPasswordRepeat.text != _controllerPassword.text){
      msgError = Strings.incorrectPwd;
      return false;
    }
    else if(!validatePwd(_controllerPassword.text)){
      msgError = Strings.regexPwd;
      return false;
    }
    return true;
  }

  void actionChangePassword() {
    checkConnection().then((value) async {
      if (value) {
        Future callOnBoarding = providerOnBoarding.changePassword(widget.email, _controllerPassword.text);
        await callOnBoarding.then((response) {
          showSnackBar(response);
          pushReplaceAllPageCustom(const Login());
          }, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }

}