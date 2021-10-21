import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class Login extends StatelessWidget {
  const Login({Key? key}) : super(key: key);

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
                                  fontFamily: "DosisSemiBold",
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
                                  color: CustomColors.white_800, spreadRadius: 0.2)
                            ]),
                        margin: EdgeInsets.symmetric(horizontal: 30),
                        child: Column(
                          children: [
                            SizedBox(height: 20),
                            //Email
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(width: 10),
                                SizedBox(width: 5),
                                Text(
                                  AppLocalizations.of(context)!.email,
                                  style:
                                  TextStyle(color: CustomColors.dark_blue_300),
                                )
                              ],
                            ),

                            Container(
                              padding: EdgeInsets.all(16),
                              child: TextField(
                                decoration: InputDecoration(
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: CustomColors.gray)
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: CustomColors.dark_blue_300)
                                  ),
                                  prefixIcon: Image.asset('assets/imgs/ic_email.png'),
                                  hintText: AppLocalizations.of(context)!.email,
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
                                  TextStyle(color: CustomColors.dark_blue_300),
                                )
                              ],
                            ),
                            Container(
                              padding: EdgeInsets.all(16),
                              child: TextField(
                                obscureText: true,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: CustomColors.white_100,
                                  enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(color: CustomColors.gray)
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(color: CustomColors.dark_blue_300)
                                  ),
                                  prefixIcon: Image.asset('assets/imgs/ic_lock.png'),
                                  suffixIcon: Icon(Icons.visibility_off, color: CustomColors.gray,),
                                  hintText: AppLocalizations.of(context)!.password,
                                  hintStyle: TextStyle(
                                      color: CustomColors.gray
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(AppLocalizations.of(context)!.forgotPassword),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              child: ElevatedButton(
                                onPressed: () {  },
                                child: Text(AppLocalizations.of(context)!.login, style: TextStyle(
                                  fontSize: 15
                                ),),

                              ),
                            )
                            //Input email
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
