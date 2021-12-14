import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pinput/pin_put/pin_put.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/change_password_page.dart';
import 'package:toc_toc_prof/src/ui/widgets/loading_progress.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class ValidateCodePage extends StatefulWidget {
  final String email;

  const ValidateCodePage({Key? key, required this.email}) : super(key: key);


  @override
  State<ValidateCodePage> createState() => _ValidateCodePageState();
}

class _ValidateCodePageState extends State<ValidateCodePage> {
  final _controllerCode = TextEditingController();
  final _codeFocus = FocusNode();
  String msgError = '';
  final providerOnBoarding = Get.find<ProviderOnBoarding>();

  @override
  Widget build(BuildContext context) {
   return Scaffold(
     body: SafeArea(
       child:Stack(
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
                         Container(
                           margin: const EdgeInsets.symmetric(horizontal: 30),
                           child: const Text(
                             Strings.textSendEmail,
                             textAlign: TextAlign.center,
                             style: TextStyle(
                                 color: CustomColors.dark_blue_300,
                                 fontFamily: Fonts.fontMedium),
                           ),
                         ),
                         Container(
                           margin: const EdgeInsets.only(left: 16,right: 16,top: 50,bottom: 20,),
                           child: textFieldCode(),
                         ),
                         InkWell(
                           onTap: ()=>resendCode(),
                           child: Container(
                             margin: const EdgeInsets.symmetric(vertical: 20),
                             child: const Text(
                               Strings.resendCode,
                               style: TextStyle(
                                   decoration: TextDecoration.underline,
                                   fontFamily: Fonts.fontMedium,
                                   fontSize: 15),
                             ),
                           ),
                         ),
                         Container(
                           padding: const EdgeInsets.symmetric(
                               horizontal: 10, vertical: 5),
                           child: buttonCustom(
                                   ()=>callValidateCode(),
                               Strings.verify,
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

  Widget textFieldCode () {
    return PinPut(
      fieldsCount: 4,
      autofocus: false,
      inputFormatters: const <TextInputFormatter>[
      ],
      fieldsAlignment: MainAxisAlignment.center,
      onSubmit: (String pin) => print('object'),
      focusNode: _codeFocus,
      controller: _controllerCode,
      textStyle: const TextStyle(
          fontSize:37,
          fontFamily: Fonts.fontBook,
          color: CustomColors.dark_blue_300
      ),
      eachFieldPadding: const EdgeInsets.all(7),
      eachFieldMargin: const EdgeInsets.all(5),
      eachFieldHeight: 55,
      eachFieldWidth: 55,
      submittedFieldDecoration: decorationTextFieldCodePhone.copyWith(
        borderRadius: BorderRadius.circular(10.0),
      ),
      selectedFieldDecoration: decorationTextFieldCodePhone,
      followingFieldDecoration: decorationTextFieldCodePhone.copyWith(
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
          color: CustomColors.grayBorder,
        ),
      ),
    );
  }

  void callValidateCode(){
    if(validateFields()){
     actionValidateCode();
    }else{
      showSnackBarError(msgError);
    }
  }

  bool validateFields(){
    if(_controllerCode.text.isEmpty){
      msgError = Strings.invalidCode;
      return false;
    }else if(_controllerCode.text.length != 4){
      msgError = Strings.invalidCode;
      return false;
    }
    return true;
  }

  void actionValidateCode() {
    checkConnection().then((value) async {
      if (value) {
        Future callOnBoarding = providerOnBoarding.validateCode(widget.email, _controllerCode.text);
        await callOnBoarding.then((response) {
          showSnackBar(response);
          pushPageCustom(ChangePasswordPage(email:widget.email ,));
          }, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }

  void resendCode() {
    checkConnection().then((value) async {
      if (value) {
        Future callOnBoarding = providerOnBoarding.recoveryPassword(widget.email);
        await callOnBoarding.then((response) {
          showSnackBar(response);
          }, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }
}