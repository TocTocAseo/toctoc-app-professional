import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/controller_order.dart';
import 'package:toc_toc_prof/src/models/order.dart';
import 'package:toc_toc_prof/src/models/user.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class CommentUserPage extends StatefulWidget {
  final int? id;
  const CommentUserPage({ Key? key, required this.id}) : super(key: key);

  @override
  State<CommentUserPage> createState() => _CommentUserPage();
}

class _CommentUserPage extends State<CommentUserPage> {
  final controllerOrder = Get.put(ControllerOrder());
  var _controllerComment = TextEditingController();
  var _commentFocus = FocusNode();
  String commentData="";
  String ratingData="";
  String rateService ="0";
  var user = User.fromJson(jsonDecode(Preferences().dataUser??""));
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
           SingleChildScrollView(
             child: Padding(
               padding: const EdgeInsets.all(10),
               child: Container(
          color: CustomColors.white_500,
          child:   Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     const SizedBox(height: 90),
                     const Text(Strings.writeMessage,
                     style: TextStyle(
                         fontSize: 19,
                         fontFamily: Fonts.fontSemiBold,
                         color: CustomColors.dark_blue_300
                     ),),
                     comment(),
                     const SizedBox(height: 20),
                     rating(),
                     const SizedBox(height: 20),
                     Row(
                       mainAxisAlignment: MainAxisAlignment.center,
                       children: [
                         btnCustom(
                             150, Strings.send, CustomColors.text_blue, Colors.white,
                                 () {
                                    sendData(widget.id.toString(), commentData );
                             }),
                       ],
                     ),
                   ],
                 )
          ),
             ),
           ),
          appBarCustom(
              context,
              Strings.schedule,
              IconButton(
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              IconButton(
                  icon: Image.asset("assets/imgs/ic_notifications.png"),
                  onPressed: null)),
        ],
      ),
    );
  }

 Widget comment (){
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height*0.2,
      margin: const EdgeInsets.all(15),
      decoration:  BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white),
      child: TextFormField(
        controller: _controllerComment,
        inputFormatters: <TextInputFormatter>[
          LengthLimitingTextInputFormatter(120),
        ],
        decoration: const InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            fillColor: CustomColors.white,
            border: InputBorder.none,
            filled: true,
            hintText: 'Ej: Hay mucho tráfico',
            hintStyle: TextStyle(
                fontFamily: Fonts.fontBook,
                fontSize: 17,
                color: CustomColors.black)),
        style: const TextStyle(
            fontFamily: Fonts.fontBook,
            fontSize: 17,
            color: CustomColors.black),
        maxLines: null,
        maxLength: 120,
        textAlign: TextAlign.start,
        onChanged: (String value) {
          String result;
          result = value;
          if (result.length > 120) {
            result = result.substring(0, 120);
            _controllerComment.text = result;
            commentData =_controllerComment.text;
            _controllerComment.selection =
                TextSelection.fromPosition(TextPosition(offset: result.length));
          }
        },
        textCapitalization: TextCapitalization.sentences,
        keyboardType: TextInputType.text,
        focusNode: _commentFocus,
      ),
    );
 }
 Widget rating(){
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height*0.25,
      margin: const EdgeInsets.all(15),
      decoration:  BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(Strings.rateUser, style: TextStyle(
                fontFamily: Fonts.fontSemiBold,
                fontSize: 19,
                color: CustomColors.black),),
            const SizedBox(height: 10),
            const Divider(color: CustomColors.gray),
            const SizedBox(height: 10),
            const Text(Strings.rateOneToFive, style: TextStyle(
                fontFamily: Fonts.fontSemiBold,
                fontSize: 17,
                color: CustomColors.text_blue),),
            const SizedBox(height: 10),
            /*Rating*/
            RatingBar.builder(
              itemSize: 50,
              initialRating: 1,
              minRating: 1,
              direction: Axis.horizontal,
              itemCount: 5,
              itemBuilder: (context, _) => const Icon(
                Icons.star,
                color: CustomColors.yellow,
              ),
              onRatingUpdate: (ratingServices) {
                rateService = ratingServices.toString();
              },
            ),
          ],
        ),
      ),
    );
 }
 Future sendData( String id, String comment) async{
   Future  callSubOrder = controllerOrder.userComment(id, comment);
 }
}