import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/models/order.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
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
              const Padding(
                padding: EdgeInsets.only(left: 20,),
                child: CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.redAccent,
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
                            children: const [
                              Text(
                                Strings.client,
                                style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: Fonts.fontBook,
                                    color: CustomColors.dark_blue_300),
                              ),
                              Text(
                                "Pepito Perez",
                                style: TextStyle(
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
                      itemService(Strings.zone, order.type??''),
                      itemService(Strings.service, "Casa"),
                      itemService(Strings.date, "Casa"),
                      itemService(Strings.hour, "Casa"),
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