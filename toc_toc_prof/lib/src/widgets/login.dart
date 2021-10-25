import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login>{
bool _isObscure = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height,
            child: Stack(
              children: <Widget>[
                Column(
                  children: [
                    Container(
                      color: CustomColors.dark_blue_300,
                      height: MediaQuery.of(context).size.height*0.40,
                    ),
                    Expanded(
                      child: Container(
                        color: CustomColors.white_500,
                      ),
                    ),
                  ],
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      child: Container(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset("assets/imgs/login_icon.png",height: MediaQuery.of(context).size.height*0.13 ,),
                            Text(
                              AppLocalizations.of(context)!.login,
                              style: TextStyle(
                                  color: CustomColors.white,
                                  fontFamily: "Dosis-SemiBold",
                                  fontSize: 30),
                            ),
                          ],
                        ),
                        width: double.infinity,
                        height: MediaQuery.of(context).size.height*0.33,
                      ),
                    ),
                    Form(
                      child: Container(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(23),
                            color: CustomColors.white,
                            boxShadow: [
                              BoxShadow(
                                  color: CustomColors.white_800.withOpacity(0.5), spreadRadius: 0.1,
                                blurRadius: 7,
                                offset: Offset(0,1),)
                            ]),
                        margin: EdgeInsets.symmetric(horizontal: 30),
                        child: Column(
                          children: [
                            SizedBox(height: 40),
                            //Email
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(width: 20),
                                Text(
                                  AppLocalizations.of(context)!.email,
                                  style:
                                  TextStyle(color: CustomColors.dark_blue_300,
                                  fontFamily: "Dosis-Book"),
                                )
                              ],
                            ),

                            Container(
                              padding: EdgeInsets.all(16),
                              child: TextField(
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: CustomColors.white_100.withOpacity(0.585),
                                  enabledBorder: const OutlineInputBorder(
                                      borderSide: BorderSide(color: CustomColors.white_900)
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: CustomColors.dark_blue_300)
                                  ),
                                  prefixIcon: Image.asset('assets/imgs/ic_email.png'),
                                  hintText: AppLocalizations.of(context)!.email,
                                  hintStyle: TextStyle(
                                      color: CustomColors.gray.withOpacity(0.65)
                                  ),
                                ),

                              ),
                            ),
                            SizedBox(height: 10),
                            //Password
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(width: 10),
                                SizedBox(width: 5),
                                Text(
                                  AppLocalizations.of(context)!.password,
                                  style:
                                  TextStyle(color: CustomColors.dark_blue_300, fontFamily: "Dosis-Book"),
                                )
                              ],
                            ),
                            Container(
                              padding: EdgeInsets.all(16),
                              child: TextField(
                                obscureText: _isObscure,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: CustomColors.white_100.withOpacity(0.585),
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: CustomColors.white_900)
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: CustomColors.dark_blue_300)
                                  ),
                                  prefixIcon: Image.asset('assets/imgs/ic_lock.png'),
                                  suffixIcon: IconButton(
                                    icon: Icon( _isObscure ? Icons.visibility : Icons.visibility_off),
                                    onPressed: (){
                                      setState(() {
                                        _isObscure = !_isObscure;
                                      });
                                    },
                                  ),
                                  hintText: AppLocalizations.of(context)!.password,
                                  hintStyle: TextStyle(
                                      color: CustomColors.gray.withOpacity(0.65)
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(AppLocalizations.of(context)!.forgotPassword,
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                                fontFamily: "Dosis-Medium",
                              fontSize: 15
                            ),),
                            SizedBox(height: 10),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              child: Container(
                                decoration: BoxDecoration(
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
                                    backgroundColor: MaterialStateProperty.all<Color>(CustomColors.dark_blue_300)
                                  ),
                                  onPressed: () {  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                                    child: Text(AppLocalizations.of(context)!.login, style: TextStyle(
                                      fontSize: 19, color: CustomColors.white,
                                      fontFamily: "Dosis-Medium"
                                    ),),
                                  ),

                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
    ;
  }
}
