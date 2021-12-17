import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';
import 'package:toc_toc_prof/src/ui/home/menuDrawer/home_page.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/forgot_password_page.dart';
import 'package:toc_toc_prof/src/ui/widgets/loading_progress.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool _isObscure = true;
  String msgError = '';
  final _controllerEmail = TextEditingController();
  final _controllerPassword = TextEditingController();
  final providerOnBoarding = Get.put(ProviderOnBoarding());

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
                        Text(
                          AppLocalizations.of(context)!.login,
                          style: const TextStyle(
                              color: CustomColors.white,
                              fontFamily: "Dosis-SemiBold",
                              fontSize: 28),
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
                          const SizedBox(height: 35),
                          //Email
                          Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              AppLocalizations.of(context)!.email,
                              style: const TextStyle(
                                  color: CustomColors.dark_blue_300,
                                  fontFamily: "Dosis-Book"),
                            ),
                          ),

                          Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 5),
                            height: 50,
                            child: TextField(
                              controller: _controllerEmail,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor:
                                    CustomColors.white_100.withOpacity(0.585),
                                enabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.white_900)),
                                focusedBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.dark_blue_300)),
                                prefixIcon: const Icon(
                                  CupertinoIcons.mail,
                                  color: CustomColors.dark_blue_300,
                                ),
                                hintText: AppLocalizations.of(context)!.email,
                                hintStyle: TextStyle(
                                    color: CustomColors.gray.withOpacity(0.65),
                                    fontFamily: Fonts.fontBook),
                              ),
                              style:
                                  const TextStyle(fontFamily: Fonts.fontBook),
                            ),
                          ),

                          //Password

                          Container(
                            alignment: Alignment.centerLeft,
                            margin: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            child: Text(
                              AppLocalizations.of(context)!.password,
                              style: const TextStyle(
                                  color: CustomColors.dark_blue_300,
                                  fontFamily: Fonts.fontBook),
                            ),
                          ),
                          Container(
                            height: 50,
                            margin: const EdgeInsets.symmetric(horizontal: 16),
                            child: TextField(
                              controller: _controllerPassword,
                              obscureText: _isObscure,
                              decoration: InputDecoration(
                                fillColor:
                                    CustomColors.white_100.withOpacity(0.585),
                                enabledBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.white_900)),
                                focusedBorder: const OutlineInputBorder(
                                    borderSide: BorderSide(
                                        color: CustomColors.dark_blue_300)),
                                prefixIcon: const Icon(
                                  Icons.lock_outline,
                                  color: CustomColors.dark_blue_300,
                                ),
                                suffixIcon: IconButton(
                                  icon: Icon(_isObscure
                                      ? Icons.visibility
                                      : Icons.visibility_off),
                                  onPressed: () {
                                    setState(() {
                                      _isObscure = !_isObscure;
                                    });
                                  },
                                ),
                                hintText:
                                    AppLocalizations.of(context)!.password,
                                hintStyle: TextStyle(
                                    color: CustomColors.gray.withOpacity(0.65),
                                    fontFamily: Fonts.fontBook),
                              ),
                                style: const TextStyle(
                                    fontFamily: Fonts.fontBook)),
                          ),
                          const SizedBox(height: 30),
                          InkWell(
                            onTap: () => Get.to(const ForgotPasswordPage(),
                                transition: Transition.rightToLeft,
                                curve: Curves.decelerate,
                                duration: const Duration(milliseconds: 500)),
                            child: Text(
                              AppLocalizations.of(context)!.forgotPassword,
                              style: const TextStyle(
                                  decoration: TextDecoration.underline,
                                  fontFamily: "Dosis-Medium",
                                  fontSize: 15),
                            ),
                          ),
                          const SizedBox(height: 30),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            child: Container(
                              decoration: const BoxDecoration(
                                boxShadow: <BoxShadow>[
                                  BoxShadow(
                                    color: CustomColors.shadow_blue,
                                    spreadRadius: 0.1,
                                    blurRadius: 7,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                style: ButtonStyle(
                                    backgroundColor:
                                        MaterialStateProperty.all<Color>(
                                            CustomColors.dark_blue_300)),
                                onPressed: ()=> callLogin(),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 40, vertical: 10),
                                  child: Text(
                                    AppLocalizations.of(context)!.login,
                                    style: const TextStyle(
                                        fontSize: 19,
                                        color: CustomColors.white,
                                        fontFamily: "Dosis-Medium"),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Obx(()=> Visibility(
                visible: providerOnBoarding.isLoading.value,
                child: const LoadingProgress()))

          ],
        ),
      ),
    );
  }

  void callLogin(){
    if(validateFields()){
      actionLogin();
    }else{
      showSnackBarError(msgError);
    }
  }

  bool validateFields(){
    if(_controllerEmail.text.isEmpty){
      msgError = Strings.emptyEmail;
      return false;
    }else if(!GetUtils.isEmail(_controllerEmail.text)){
      msgError = Strings.invalidEmail;
      return false;
    }else if(_controllerPassword.text.isEmpty){
      msgError = Strings.emptyPwd;
      return false;
    }
    return true;
  }


  void actionLogin() {
    checkConnection().then((value) async {
      if (value) {
        Future callOnBoarding = providerOnBoarding.loginApi(context,_controllerEmail.text.trim(), _controllerPassword.text.trim());
        await callOnBoarding.then((response) {Get.to(const HomePage());}, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }
}
