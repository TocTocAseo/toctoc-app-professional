import 'package:flutter/material.dart';
//import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/login.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class Tour extends StatelessWidget {

  const Tour({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _prefs = Preferences();
    return Scaffold(
        body: Stack(children: <Widget>[
          Container(
            child: (SizedBox(
              height: MediaQuery.of(context).size.height * 1,
              child: Image.asset(
                "assets/imgs/ic_tour.png",
                fit: BoxFit.fill,
              ),
            )),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                alignment: Alignment.center,
                child: const Text(
                  Strings.welcome,
                  style: TextStyle(
                      color: CustomColors.white,
                      fontSize: 24,
                      fontFamily: "Dosis-SemiBold"),
                ),
              ),
              const SizedBox(height: 5),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                alignment: Alignment.center,
                child: const Text(
                  Strings.invitation,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: CustomColors.white,
                      fontSize: 20,
                      fontFamily: "Dosis-Book"),
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: ElevatedButton(
                  style: ButtonStyle(
                      backgroundColor: MaterialStateProperty.all<Color>(
                          CustomColors.light_blue)),
                  onPressed: () {
                        pushPageCustom(const Login());
                  },
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 70, vertical: 10),
                    child: Text(Strings.start,
                        style: TextStyle(
                            color: CustomColors.white,
                            fontSize: 21,
                            fontFamily: "Dosis-SemiBold")),
                  ),
                ),
              ),
              const SizedBox(height: 50),
            ],
          )
        ]));
  }
}
