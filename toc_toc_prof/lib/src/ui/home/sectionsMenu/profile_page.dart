import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:toc_toc_prof/src/models/user.dart';
import 'package:toc_toc_prof/src/utils/back_handle.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/singleton.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _controllerName = TextEditingController();
  final _controllerEmail= TextEditingController();
  final _controllerphone= TextEditingController();
  var user = User.fromJson(jsonDecode(Preferences().dataUser??""));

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
                  children: [
                    Container(
                      color: CustomColors.dark_blue_300,
                      height: MediaQuery.of(context).size.height * 0.45,
                    ),
                    Expanded(
                        child: Container(
                      color: CustomColors.white_500,
                    ))
                  ],
                ),
                SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.28,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  InkWell(
                                    onTap: () => ZoomDrawer.of(context)!.toggle(),
                                    child: const Align(
                                      alignment: Alignment.centerLeft,
                                      child: Image(
                                        fit: BoxFit.cover,
                                        image: AssetImage(
                                            'assets/imgs/ic_arrow_back.png'),
                                        height: 30,
                                        width: 30,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                      width: MediaQuery.of(context).size.width *
                                          0.35),
                                  const Text(
                                    Strings.profile,
                                    style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 22,
                                        fontFamily: Fonts.fontSemiBold),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  height: 80,
                                  width: 80,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child:  Container(
                                      decoration: BoxDecoration(
                                          color: CustomColors.purple,
                                          border: Border.all(
                                              color: CustomColors.purple,
                                              width: 1),
                                          borderRadius: BorderRadius.all(Radius.circular(100))),
                                    child: Padding(
                                      padding: const EdgeInsets.all(5),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.all(Radius.circular(100)),
                                        child: FadeInImage.memoryNetwork(
                                          fit: BoxFit.fill,
                                          placeholder: kTransparentImage,
                                          image: user.photoUrl??
                                          'assets/imgs/ic_empty.png',
                                          height: 80,
                                          width: 80,

                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children:  [
                                     Text(user.fullName??"",
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontFamily: Fonts.fontBook)),
                                     Text(user.occupation??"",
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 14,
                                            fontFamily: Fonts.fontBook)),
                                    const SizedBox(height: 3),
                                    Container(
                                      width: MediaQuery.of(context).size.width*0.35,
                                      height: 1,
                                      color: CustomColors.white,
                                      child:const Text("eeee")
                                    ),
                                    const SizedBox(height: 2),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        const Text(
                                          Strings.rating,
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontFamily: Fonts.fontBook),
                                        ),
                                        const SizedBox(width: 5),
                                        const Image(
                                          width: 15,
                                          height: 15,
                                          image: AssetImage(
                                            "assets/imgs/ic_rating.png",
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 1,
                                        ),
                                        Text(
                                          (user.rate??1).toString(),
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 18,
                                              fontFamily: Fonts.fontRegular),
                                        ),
                                      ],
                                    )
                                  ],
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 10),
                      //Form Data
                      Form(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(23),
                            color: CustomColors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: CustomColors.white_800.withOpacity(0.2),
                                  spreadRadius: 0.1,
                                  blurRadius: 7,
                                  offset: const Offset(0, 1),
                                )
                              ]
                          ),
                          margin:const EdgeInsets.symmetric(horizontal: 20),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 40),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                //Name
                                const Padding(
                                  padding:  EdgeInsets.symmetric(horizontal: 16),
                                  child: Text(
                                      Strings.name_completed,
                                    style: TextStyle(
                                        color: CustomColors.dark_blue_300,
                                        fontSize: 18,
                                        fontFamily: Fonts.fontRegular),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 5),
                                  height: 50,
                                  child: TextField(
                                    controller: _controllerName,
                                    enabled: false,
                                    decoration: InputDecoration(
                                      filled: true,
                                      fillColor:
                                      CustomColors.white_100.withOpacity(0.3),
                                      enabledBorder: const OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: CustomColors.white)),
                                      focusedBorder: const OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: CustomColors.dark_blue_300)),
                                      prefixIcon: const Icon(
                                        CupertinoIcons.person,
                                        color: CustomColors.dark_blue_300,
                                      ),
                                      hintText: user.fullName??"",
                                      hintStyle: TextStyle(
                                          color: CustomColors.gray.withOpacity(0.65),
                                          fontSize: 18,
                                          fontFamily: Fonts.fontBook),
                                    ),
                                    style:
                                    const TextStyle(fontFamily: Fonts.fontBook),
                                  ),
                                ),
                                SizedBox(height: 10),
                                //Email
                                const Padding(
                                  padding:  EdgeInsets.symmetric(horizontal: 16),
                                  child: Text(
                                    Strings.email,
                                    style: TextStyle(
                                        color: CustomColors.dark_blue_300,
                                        fontSize: 18,
                                        fontFamily: Fonts.fontRegular),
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
                                      enabled: false,
                                      fillColor:
                                      CustomColors.white_100.withOpacity(0.3),
                                      enabledBorder: const OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: CustomColors.white)),
                                      focusedBorder: const OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: CustomColors.dark_blue_300)),
                                      prefixIcon: const Icon(
                                        CupertinoIcons.mail,
                                        color: CustomColors.dark_blue_300,
                                      ),
                                      hintText: user.email??"",
                                      hintStyle: TextStyle(
                                          color: CustomColors.gray.withOpacity(0.65),
                                          fontSize: 18,
                                          fontFamily: Fonts.fontBook),
                                    ),
                                    style:
                                    const TextStyle(fontFamily: Fonts.fontBook),
                                  ),
                                ),
                                SizedBox(height: 10),
                                //Phone
                                const Padding(
                                  padding:  EdgeInsets.symmetric(horizontal: 16),
                                  child: Text(
                                    Strings.phone,
                                    style: TextStyle(
                                        color: CustomColors.dark_blue_300,
                                        fontSize: 18,
                                        fontFamily: Fonts.fontRegular),
                                  ),
                                ),
                                Container(
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 5),
                                  height: 50,
                                  child: TextField(
                                    controller: _controllerphone,
                                    decoration: InputDecoration(
                                      filled: true,
                                      enabled: false,
                                      fillColor:
                                      CustomColors.white_100.withOpacity(0.3),
                                      enabledBorder: const OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: CustomColors.white)),
                                      focusedBorder: const OutlineInputBorder(
                                          borderSide: BorderSide(
                                              color: CustomColors.dark_blue_300)),
                                      prefixIcon: const Icon(
                                        CupertinoIcons.phone,
                                        color: CustomColors.dark_blue_300,
                                      ),
                                      hintText:  user.phoneNumber??"",
                                      hintStyle: TextStyle(
                                          color: CustomColors.gray.withOpacity(0.65),
                                          fontSize: 18,
                                          fontFamily: Fonts.fontBook),
                                    ),
                                    style:
                                    const TextStyle(fontFamily: Fonts.fontBook),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ));
  }
}
