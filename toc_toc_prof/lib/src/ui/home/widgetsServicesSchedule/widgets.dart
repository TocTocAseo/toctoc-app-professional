import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/models/order.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

Widget itemService(String label,String textItem){
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
            fontSize: 16,
            fontFamily: Fonts.fontSemiBold,
            color: CustomColors.dark_blue_300),
      ),
      Flexible(
        flex: 2,
        child: Text(
          textItem,
          maxLines: 2,
          style: const TextStyle(
              fontSize: 16,
              fontFamily: Fonts.fontBook,
              color: CustomColors.dark_blue_300),
        ),
      ),
    ],
  );
}

Widget itemListService(Order order){
  return SizedBox(
    width: double.infinity,
    child: Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
            children: [
               Padding(
                padding: const EdgeInsets.only(left: 20,),
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey.withOpacity(.3),
                  child: validateUrl(order.client?.photoUrl??'null')?Container():Image.asset("assets/imgs/img_not_found.png",width: 30,),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children:  [
                              const Text(
                                Strings.client,
                                style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: Fonts.fontBook,
                                    color: CustomColors.dark_blue_300),
                              ),
                              Text(
                                order.client?.fullName??'',
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontFamily: Fonts.fontSemiBold,
                                    color: CustomColors.dark_blue_300),
                              ),
                            ],
                          ),
                          Text(
                            Strings.serviceNum+"${order.id??'0'}",
                            style: const TextStyle(
                                fontSize: 16,
                                fontFamily: Fonts.fontBook,
                                color: CustomColors.dark_blue_300),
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