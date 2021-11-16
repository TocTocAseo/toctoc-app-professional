import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/widgets/home_page.dart';

class Tour extends StatelessWidget {
  const Tour({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: Stack(children: <Widget>[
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
              child: Text(
                AppLocalizations.of(context)!.welcome,
                style: TextStyle(
                    color: CustomColors.white,
                    fontSize: 26,
                    fontFamily: "Dosis-SemiBold"),
              ),
            ),
            SizedBox(height: 5),
            Container(
              alignment: Alignment.center,
              child: Text(
                AppLocalizations.of(context)!.invitation,
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: CustomColors.white,
                    fontSize: 22,
                    fontFamily: "Dosis-Book"),
              ),
            ),
            SizedBox(height: 24),
            Center(
              child: ElevatedButton(
                style: ButtonStyle(
                    backgroundColor: MaterialStateProperty.all<Color>(
                        CustomColors.light_blue)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => HomePage()),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 70, vertical: 10),
                  child: Text(AppLocalizations.of(context)!.start,
                      style: TextStyle(
                          color: CustomColors.white,
                          fontSize: 26,
                          fontFamily: "Dosis-SemiBold")),
                ),
              ),
            ),
            SizedBox(height: 50),
          ],
        )
      ]),
    ));
  }
}
