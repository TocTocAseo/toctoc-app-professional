import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/models/order.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';

Widget itemService(String label,String textItem){
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
            fontSize: 18,
            fontFamily: Fonts.fontSemiBold,
            color: CustomColors.dark_blue_300),
      ),
      Flexible(
        flex: 2,
        child: Text(
          textItem,
          maxLines: 2,
          style: const TextStyle(
              fontSize: 18,
              fontFamily: Fonts.fontBook,
              color: CustomColors.dark_blue_300),
        ),
      ),
    ],
  );
}

Widget itemListService(Order order, BuildContext context){
  return SizedBox(
    width: MediaQuery.of(context).size.width*0.9,
    child: Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
               Padding(
                padding: const EdgeInsets.only(left: 10,),
                child: CircleAvatar(
                  radius: 35,
                  backgroundColor: Colors.grey.withOpacity(.3),
                  child: validateUrl(order.client?.photoUrl??'null')?userPhoto(order.client?.photoUrl):Image.asset("assets/imgs/img_not_found.png",width: 30,),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children:  [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    Strings.client,
                                    style: TextStyle(
                                        fontSize: 18,
                                        fontFamily: Fonts.fontBook,
                                        color: CustomColors.dark_blue_300),
                                  ),
                                  SizedBox(width: MediaQuery.of(context).size.width*0.1,),
                                  Text(
                                    Strings.serviceNum+"${order.id??'0'}",
                                    style: const TextStyle(
                                        fontSize: 18,
                                        fontFamily: Fonts.fontBook,
                                        color: CustomColors.dark_blue_300),
                                  ),
                                ],
                              ),
                              Text(
                                order.client?.fullName??'',
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontFamily: Fonts.fontSemiBold,
                                    color: CustomColors.dark_blue_300),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 10,),
                      //itemService(Strings.zone, order.type??''),
                      itemService(Strings.service, typeService(order.type??'')),
                      itemService(Strings.date,  order.suborders!.isNotEmpty?order.suborders![0].dateOrder??'':formatDate(DateTime.now(), 'dd-MM-yyyy', "es_CO")),
                      itemService(Strings.hour, order.suborders!.isNotEmpty?order.suborders![0].startHour??'':formatDate(DateTime.now(),  'h:mm a', "es_CO")),
                      const SizedBox(height: 10,),
                      buttonCustomOutLine((){}, Strings.viewService, CustomColors.light_blue),
                      const SizedBox(height: 10,),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Divider()
        ],
      ),
    ),
  );
}
Widget userPhoto(String? photo){
  return Container(
    child: ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(100)),
      child: FadeInImage.memoryNetwork(
        fit: BoxFit.fill,
        placeholder: kTransparentImage,
        image: photo??
            'assets/imgs/ic_empty.png',
        height: 80,
        width: 80,

      ),
    ),
  );
}