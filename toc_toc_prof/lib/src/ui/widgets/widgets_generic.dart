import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import 'package:get/get_navigation/src/snackbar/snack.dart';
import 'package:lottie/lottie.dart';
import 'package:page_transition/page_transition.dart';
import 'package:toc_toc_prof/src/animations/animate_button.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

customPageTransition(Widget page,PageTransitionType transitionType) {
  return PageTransition(
      curve: Curves.decelerate,
      child: page,
      type: transitionType,
      duration: const Duration(milliseconds: 500));
}

pushPageCustom(Widget page){
  Get.to( page,transition: Transition.rightToLeft, curve: Curves.decelerate, duration:  const Duration(milliseconds: 500));
}
popPageCustom(Widget page){
  Get.to( page,transition: Transition.rightToLeft, curve: Curves.decelerate, duration:  const Duration(milliseconds: 500));
}
pushReplaceAllPageCustom(Widget page){
  Get.offAll(page,transition: Transition.rightToLeft, curve: Curves.decelerate, duration:  const Duration(milliseconds: 500));
}

Widget appBarCustom(BuildContext context, String title,Widget iconLeft, Widget iconRight){
  return  Container(
    width: double.infinity,
    padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
    decoration: const BoxDecoration(
        color: CustomColors.dark_blue_300,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        )
    ),
    child: SizedBox(
      height: AppBar().preferredSize.height,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          iconLeft,
          Text(
            title,
            style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontFamily: Fonts.fontSemiBold
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: iconRight,
          ),
        ],
      ),
    ),
  );
}
Widget appBarCustomHelper(BuildContext context, String title,Widget iconLeft, Widget iconRight){
  return  Container(
    width: double.infinity,
    padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
    decoration: const BoxDecoration(
        color: CustomColors.dark_blue_300,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        )
    ),
    child: SizedBox(
      height: AppBar().preferredSize.height,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          iconLeft,
          Text(
            title,
            style: const TextStyle(
                color: CustomColors.dark_blue_300,
                fontSize: 22,
                fontFamily: Fonts.fontSemiBold
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: iconRight,
          ),
        ],
      ),
    ),
  );
}
Widget inputTexField(TextEditingController controllerText,IconData icon, Color colorIcon,String textHint){
  return TextField(
    controller: controllerText ,
    decoration: InputDecoration(
      border: InputBorder.none,
      filled: true,
      enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: CustomColors.white_900)
      ),
      focusedBorder:const OutlineInputBorder(
          borderSide: BorderSide(color: CustomColors.white_900)
      ) ,
      prefixIcon: Icon(icon,color: colorIcon,),
      hintText: textHint,
      hintStyle: TextStyle(
          color: CustomColors.gray.withOpacity(0.65),
          fontFamily: Fonts.fontBook
      ),
    ),
    style: const TextStyle(
        fontFamily: Fonts.fontBook
    ),
  );
}

Widget inputTexFieldPwd(TextEditingController controllerText,bool statePwd,Function changeView, String hintPwd){
  return TextField(
    obscureText: statePwd,
    controller: controllerText,
    decoration: InputDecoration(
      fillColor: CustomColors.white_100.withOpacity(0.585),
      enabledBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: CustomColors.white_900)
      ),
      focusedBorder:const OutlineInputBorder(
          borderSide: BorderSide(color: CustomColors.white_900)
      ),
      prefixIcon: const Icon(Icons.lock_outline,color: CustomColors.dark_blue_300,),
      suffixIcon: IconButton(
        icon: Icon(statePwd ? Icons.visibility_off:Icons.visibility ),
        onPressed: ()=>changeView(),
      ),
      hintText: hintPwd,
      hintStyle: TextStyle(
          color: CustomColors.gray.withOpacity(0.65),
          fontFamily: Fonts.fontBook
      ),
    ),
      style:const TextStyle(fontFamily: Fonts.fontBook)
  );
}

Widget btnCustom(double? width,String nameButton, Color colorBackground, Color colorText, Function? action) {
  return SizedBox(
    width: width,
    height: 40,
    child: AnimateButton(
      pressEvent: action,
      body: Container(
        decoration: BoxDecoration(
            color: colorBackground,
            borderRadius: const BorderRadius.all(Radius.circular(5))),
        child: Center(
          child: Text(
            nameButton,
            style: TextStyle(
              fontFamily: Fonts.fontMedium,
              fontSize: 17,
              color: colorText,
            ),
          ),
        ),
      ),
    ),
  );
}

Widget buttonCustom(Function action,String textBtn,Color bgColor){
  return Container(
    decoration: const BoxDecoration(
      boxShadow: <BoxShadow>[
        BoxShadow(
          color: CustomColors.shadow_blue,
          spreadRadius: 0.1,
          blurRadius: 7,
          offset: Offset(0,2),
        ),
      ],
    ),
    child: ElevatedButton(
      style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(bgColor)
      ),
      onPressed: () =>action(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
        child: Text(textBtn, style: const TextStyle(
            fontSize: 21, color: CustomColors.white,
            fontFamily: Fonts.fontMedium
        ),),
      ),

    ),
  );
}

Widget buttonCustomOutLine(Function action,String textBtn,Color bgColor){
  return Container(
    decoration: BoxDecoration(
      border: Border.all(color:bgColor),
      color: bgColor.withOpacity(.1),
      borderRadius: const BorderRadius.all(Radius.circular(5))
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30,vertical: 6),
      child: Text(
        textBtn,
        style: TextStyle(
          fontFamily: Fonts.fontSemiBold,
          fontSize: 16,
          color: bgColor
        ),
      ),
    ),
  );
}

Widget buttonCustomIconOutLine(Function action,String textBtn,Color bgColor,IconData icon){
  return InkWell(
    onTap: () =>action(),
    child: Container(
      decoration: BoxDecoration(
          border: Border.all(color:bgColor),
          color: bgColor.withOpacity(.1),
          borderRadius: const BorderRadius.all(Radius.circular(5))
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              textBtn,
              style: TextStyle(
                  fontFamily: Fonts.fontSemiBold,
                  color: bgColor
              ),
            ),
            const SizedBox(width: 10,),
            Icon(icon,color: bgColor,size: 15,)
          ],
        ),
      ),
    ),
  );
}

Widget aapBarOnlyBack(BuildContext context) {
  return Container(
    width: MediaQuery.of(context).size.width,
    height: 60,
    color: Colors.transparent,
    alignment: Alignment.topCenter,
          margin: const EdgeInsets.only(left: 20),
    child: Align(
      alignment: Alignment.centerLeft,
      child: InkWell(
        onTap: ()=> Navigator.pop(context),
        child: FadeIn(
          duration: const Duration(milliseconds: 600),
          delay: const Duration(milliseconds: 150),
          child: const Image(
            height: 40,
            width: 40,
            fit: BoxFit.cover,
            image: AssetImage('assets/imgs/ic_arrow_back.png',),
          ),
        ),
      ),
    ),
  );
}

Widget backgroundApp(BuildContext context){
  return Column(
    children: [
      Column(
        children: [
          Container(
            color: CustomColors.dark_blue_300,
            height: MediaQuery.of(context).size.height * 0.40,
            child: Column(
              children: [
                aapBarOnlyBack(context)
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: CustomColors.white_500,
            ),
          ),
        ],
      ),
    ],
  );
}

Widget emptySchedule(){
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.only(left: 15,right: 15,top: 15),
    decoration: const BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(15),
        topRight: Radius.circular(15),
      )
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [

        Image.asset( "assets/imgs/ic_empty.png",
          width: 150,
          fit: BoxFit.fill,),
        const SizedBox(height: 30,),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 40),
          child: const Text(
            Strings.noSchedule,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 19,
              fontFamily: Fonts.fontBook,
              color: CustomColors.dark_blue_300
            ),
          ),
        ),
      ],
    ),
  );
}

Widget isEmpty(BuildContext context , String title, String subTitle){
  return   Padding(padding: const EdgeInsets.only( top: 20, left:10, right: 10),
    child: Container(
      height: MediaQuery.of(context).size.height*0.85,
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12)),
          color: CustomColors.white),
      child:  Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image(
            width: MediaQuery.of(context).size.width*0.5,
            height: MediaQuery.of(context).size.width*0.5,
            image: AssetImage('assets/imgs/ic_empty.png'),
          ),
          const SizedBox(
            height: 20,
          ),
           Text(
            title,
            style: const TextStyle(
                color: CustomColors.dark_blue_300,
                fontSize: 21,
                fontFamily: Fonts.fontSemiBold),
          ),const SizedBox(
            height: 20,
          ),
           Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
             subTitle,
              style: const TextStyle(
                  color: CustomColors.dark_gray,
                  fontSize: 18,
                  fontFamily: Fonts.fontBook),
              textAlign: TextAlign.center,

            ),
          )

        ],
      ),
    ),
  );
}

/*Decoration textField code phone*/
BoxDecoration get decorationTextFieldCodePhone {
  return BoxDecoration(
    color: CustomColors.grayBackground,
    border: Border.all(color: CustomColors.grayBorder,width: 1),
    borderRadius: BorderRadius.circular(10.0),
  );
}

showSnackBar(String message){
  Get.snackbar(
      "",
      message,
      titleText:
      Container(),
      messageText: Row(
        children: [
          Lottie.asset(
            'assets/lottie/good_green.json',
            width: 40,
            height: 40,
            fit: BoxFit.fill,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                message,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: Fonts.fontBook,
                  color: CustomColors.dark_blue_300,
                ),
              ),
            ),
          )
        ],
      ),
      boxShadows:   [BoxShadow(
        color: Colors.grey.withOpacity(0.5),
        spreadRadius: 5,
        blurRadius: 7,
        offset: const Offset(0, 3), // changes position of shadow
      )],
      backgroundColor: Colors.white,
      snackPosition: SnackPosition.BOTTOM,margin: const EdgeInsets.all(10),dismissDirection:  SnackDismissDirection.HORIZONTAL);
}

showSnackBarError(String message){
  Get.snackbar(
      "",
      message,
      titleText:
      Container(),
      messageText: Row(
        children: [
          Lottie.asset(
            'assets/lottie/bad.json',
            width: 40,
            height: 40,
            fit: BoxFit.fill,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Text(
                message,
                maxLines: 2,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontFamily: Fonts.fontBook,
                    fontSize: 16,
                    color: CustomColors.dark_blue_300,
                    ),
              ),
            ),
          )
        ],
      ),
      boxShadows:   [BoxShadow(
        color: Colors.grey.withOpacity(0.5),
        spreadRadius: 5,
        blurRadius: 7,
        offset: const Offset(0, 3), // changes position of shadow
      )],
      backgroundColor: Colors.white,
      snackPosition: SnackPosition.BOTTOM,margin: const EdgeInsets.all(10),dismissDirection:  SnackDismissDirection.HORIZONTAL);
}

Widget loadingWidget(AnimationController controller){
  controller.duration = const Duration(milliseconds: 1200);
  controller.repeat();
  return Lottie.asset(
    'assets/lottie/loading.json',
    width: 200,
    height: 200,
    controller: controller,
    fit: BoxFit.contain,
    repeat: true,
    onLoaded: (composition) {
      controller.duration = composition.duration;
    },
  );
}

Widget alertCustomMessage(String image, String titleAlert, String textAlert,
    Function actionNegative, Function actionPositive) {
  return WillPopScope(
    onWillPop: () async => false,
    child: Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 35),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: CustomColors.white,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  const SizedBox(height: 20),
                  Center(
                    child: Image.asset(
                      image,
                      fit: BoxFit.fill,
                      height: 50,
                      width: 50,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Visibility(
                    visible: titleAlert.isNotEmpty?true:false,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          titleAlert,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              fontFamily: Fonts.fontBook,
                              color: CustomColors.dark_blue_300,
                              fontSize: 18),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Visibility(
                    visible: textAlert.isNotEmpty?true:false,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50),
                      child: Text(
                        textAlert,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontFamily: Fonts.fontBook,
                            color: CustomColors.dark_blue_300,
                            fontSize: 15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        btnCustom(120, Strings.cancel, CustomColors.light_blue, Colors.white, actionNegative),
                        btnCustom(120, Strings.accept, CustomColors.dark_blue_300, Colors.white, actionPositive)
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

Widget alertCloseSession(String image, String titleAlert, String textAlert,
    Function actionNegative, Function actionPositive) {
  return WillPopScope(
    onWillPop: () async => false,
    child: Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Stack(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 35, vertical: 10),
                  decoration:  BoxDecoration(
                    border: Border.all(color: CustomColors.light_blue, width: 3),
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                    color: CustomColors.white,
                  ),
                  child: Container(
                    margin: const EdgeInsets.only(top: 5, right: 5),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children:[
                        const SizedBox(height: 20),
                        Visibility(
                          visible: titleAlert.isNotEmpty?true:false,
                          child: const Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                Strings.exitApp,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontFamily: Fonts.fontSemiBold,
                                    color: CustomColors.dark_blue_300,
                                    fontSize: 20),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Center(
                          child: Image.asset(
                            image,
                            fit: BoxFit.fill,
                            height: 50,
                            width: 50,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Visibility(
                          visible: titleAlert.isNotEmpty?true:false,
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Text(
                                titleAlert,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    fontFamily: Fonts.fontBook,
                                    color: CustomColors.dark_blue_300,
                                    fontSize: 18),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Visibility(
                          visible: textAlert.isNotEmpty?true:false,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 50),
                            child: Text(
                              textAlert,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontFamily: Fonts.fontBook,
                                  color: CustomColors.dark_blue_300,
                                  fontSize: 15),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 25),
                    child: SizedBox(
                      width: 30,
                      height: 30,
                      child: AnimateButton(
                        pressEvent: actionNegative,
                        body: Container(
                          decoration: const BoxDecoration(
                              color: CustomColors.light_blue,
                              borderRadius: BorderRadius.all(Radius.circular(100))),
                          child: const Image(
                            height: 30,
                            width: 30,
                            fit: BoxFit.fill,
                            image: AssetImage('assets/imgs/ic_close_blue.png'),
                          )
                        ),
                      ),
                    )
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10,),
            btnCustom(120, Strings.accept, CustomColors.light_blue, Colors.white, actionPositive)
          ],
        ),

      ),
    ),
  );
}