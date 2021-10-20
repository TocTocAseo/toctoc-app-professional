import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child:
          Stack(
            children: <Widget>[
              Container(
                color: CustomColors.white_500,
              ),
              Container(
                color: CustomColors.dark_blue_300,
                child: Expanded(
                  child: Container(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset("assets/imgs/login_icon.png"),
                        Text(Strings.get_into, style:  TextStyle(
                            color: CustomColors.white
                        ),),
                      ],
                    )
                  ),
                ),
                height: 300.0,
                width: 500,
              ),
              Align(
                alignment: Alignment.topCenter,
                child: Column(
                  children: [
                    SizedBox(height: 230),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(23),
                        color: CustomColors.white,
                        boxShadow: [
                          BoxShadow(
                            color: CustomColors.white_800,
                            spreadRadius: 0.2
                          )
                        ]
                      ),
                      width: 300,
                      height: 400,
                      child: Column(
                        children: [
                        Text(Strings.email)
                      ],),
                    ),
                  ],
                )
              )
            ],
          ),
      ),
    );
    ;
  }
}
