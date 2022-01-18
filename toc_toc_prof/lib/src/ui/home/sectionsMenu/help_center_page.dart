import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/back_handle.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/singleton.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({Key? key}) : super(key: key);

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
                    height: MediaQuery.of(context).size.height * 0.40,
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
                  Container(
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
                        children:  [
                          const Text(Strings.attentionLines,
                          style: TextStyle(
                              color: CustomColors.gray,
                              fontSize: 20,
                              fontFamily: Fonts.fontBook
                          ),),
                          const SizedBox(height: 40),
                          Row(
                            children:  [
                               const Image(
                          height: 40,
                                  image: AssetImage('assets/imgs/ic_call.png',)),
                              const SizedBox(width: 5),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(Strings.whatsappBogota,
                                    style: TextStyle(
                                        color: CustomColors.text_blue,
                                        fontSize: 18,
                                        fontFamily: Fonts.fontBook
                                    ),
                                  ),
                                  Text(Strings.bogotaWp,
                                    style: TextStyle(
                                        color: CustomColors.gray,
                                        fontSize: 18,
                                        fontFamily: Fonts.fontBook
                                    ),

                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Divider(color: CustomColors.gray,),
                          const SizedBox(height: 20),
                          Row(
                            children:  [
                              const Image(
                                  height: 40,
                                  image: AssetImage('assets/imgs/ic_call.png',)),
                              const SizedBox(width: 5),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(Strings.whatsappMedellin,
                                    style: TextStyle(
                                        color: CustomColors.text_blue,
                                        fontSize: 18,
                                        fontFamily: Fonts.fontBook
                                    ),
                                  ),
                                  Text(Strings.medellinWp,
                                    style: TextStyle(
                                        color: CustomColors.gray,
                                        fontSize: 18,
                                        fontFamily: Fonts.fontBook
                                    ),

                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Divider(color: CustomColors.gray,),
                          const SizedBox(height: 20),
                          Row(
                            children:  [
                              const Image(
                                  height: 40,
                                  image: AssetImage('assets/imgs/ic_call.png',)),
                              const SizedBox(width: 5),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(Strings.attentionLine,
                                    style: TextStyle(
                                        color: CustomColors.text_blue,
                                        fontSize: 18,
                                        fontFamily: Fonts.fontBook
                                    ),
                                  ),
                                  Text(Strings.numberAttentionLine,
                                    style: TextStyle(
                                        color: CustomColors.gray,
                                        fontSize: 18,
                                        fontFamily: Fonts.fontBook
                                    ),

                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      )
    );
  }

}