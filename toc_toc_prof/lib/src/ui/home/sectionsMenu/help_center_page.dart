import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/provider_helper_center.dart';
import 'package:toc_toc_prof/src/models/helperCenter/number.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/back_handle.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/singleton.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class HelpCenterPage extends StatefulWidget {
  const HelpCenterPage({Key? key}) : super(key: key);

  @override
  State<HelpCenterPage> createState() => _HelpCenterPageState();
}

class _HelpCenterPageState extends State<HelpCenterPage> {
  final controllerHelperCenter = Get.put(ProviderHelperCenter());
  bool hasData = true;
  @override
  void initState() {
    getNumbers();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;

    return Scaffold(
      backgroundColor: CustomColors.dark_blue_300,
      body: WillPopScope(
        onWillPop: backHandle.callToast,
        child: SafeArea(
          child: Stack(
            children: <Widget>[
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  appBarCustomHelper(context, Strings.helpCenter,  IconButton(
                    icon: const Icon(
                      Icons.menu,
                      color: Colors.white,
                    ),
                    onPressed: () => ZoomDrawer.of(context)!.toggle(),
                  ), const IconButton(
                      icon: Icon(
                        Icons.menu,
                        color: Colors.transparent,
                      ),
                      onPressed: null)),
                  const Image(
                    image: AssetImage('assets/imgs/img_background.png'),
                  )
                ],
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.30,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Column(
                              children: [Image.asset(
                                "assets/imgs/ic_logo.png",
                                width: 220,
                                fit: BoxFit.fill,
                              ),
                                const SizedBox(
                                  height: 18,
                                ),
                                const Text(
                                  Strings.contactUs,
                                  style: TextStyle(
                                      color: CustomColors.white,
                                      fontFamily: "Dosis-SemiBold",
                                      fontSize: 28),
                                ),],
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                  hasData ?Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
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
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(Strings.attentionLines,
                          style: TextStyle(
                              color: CustomColors.gray,
                              fontSize: 20,
                              fontFamily: Fonts.fontBook
                          ),),
                          const SizedBox(height: 10),
                         Container(
                           height: MediaQuery.of(context).size.height*0.4,
                             width: MediaQuery.of(context).size.width*0.9,
                             child: listNumbers())
                        ],
                      ),
                    ),
                  ): emptyNumbers()
                ],
              )
            ],
          ),
        ),
      )
    );
  }
 Widget listNumbers(){
    return Obx(
        () => controllerHelperCenter.listHelperCenter.isEmpty?emptyNumbers():ListView.builder(
            padding: const EdgeInsets.only(top: 20),
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: controllerHelperCenter.listHelperCenter.length,
            itemBuilder: (BuildContext context, int index) {
              return itemNumber(context, controllerHelperCenter.listHelperCenter[index]);
            }),
    );
 }

  Widget itemNumber(BuildContext context, Numbers numbers) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        color: CustomColors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 1,
              ),
              Row(
                children:  [
                  const Image(
                      height: 40,
                      image: AssetImage('assets/imgs/ic_call.png',)),
                  const SizedBox(width: 5),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(numbers.type??"",
                        style: const TextStyle(
                            color: CustomColors.text_blue,
                            fontSize: 18,
                            fontFamily: Fonts.fontBook
                        ),
                      ),
                      Text(numbers.resource??"",
                        style: const TextStyle(
                            color: CustomColors.gray,
                            fontSize: 18,
                            fontFamily: Fonts.fontBook
                        ),

                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(
                height: 5,
              ),
              const Divider(
                color: CustomColors.gray,
              )
            ],
          ),
        ),
      ),
    );
  }


  Widget emptyNumbers(){
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(left: 15,right: 15,top: 15),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(
            Radius.circular(15)
          )
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Image.asset( "assets/imgs/ic_empty.png",
              width: 140,
              fit: BoxFit.fill,),
            const SizedBox(height: 30,),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              child: const Text(
                Strings.noNumbers,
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
      ),
    );
  }
  void getNumbers(){
    checkConnection().then((value) async {
      if (value) {
        Future getNumber = controllerHelperCenter.getNumbers();
        await getNumber.then((value){
        }, onError: (error){
          showSnackBarError(error);
        });

      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }
}