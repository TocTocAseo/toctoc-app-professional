import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:toc_toc_prof/src/ui/home/widgetsServicesSchedule/widgets.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class DetailServicePage extends StatelessWidget {
  const DetailServicePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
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
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(15),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                        color: CustomColors.light_blue),
                    child: SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 10,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(
                                    left: 20,
                                  ),
                                  child: CircleAvatar(
                                    radius: 30,
                                    backgroundColor: Colors.redAccent,
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 15,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        const Text(
                                          Strings.client,
                                          style: TextStyle(
                                              fontSize: 16,
                                              fontFamily: Fonts.fontBook,
                                              color: Colors.white),
                                        ),
                                        const Text(
                                          "Pepito Perez",
                                          style: TextStyle(
                                              fontSize: 16,
                                              fontFamily: Fonts.fontSemiBold,
                                              color: Colors.white),
                                        ),
                                        const Text(
                                          "Cra. 86 a # 12g - 23",
                                          style: TextStyle(
                                              fontSize: 16,
                                              fontFamily: Fonts.fontBook,
                                              color: Colors.white),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        buttonCustomIconOutLine(() {},
                                            Strings.viewService, Colors.white,Icons.arrow_forward_ios_rounded),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  itemDataService(),
                  sectionOtherActivities(),
                  sectionComments(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 5),
                    child: buttonCustom(
                            (){},
                        Strings.startRoute,
                        CustomColors.dark_blue_300),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget itemDataService() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          color: Colors.white),
      child: SizedBox(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                Strings.serviceNum,
                style: TextStyle(
                    fontSize: 19,
                    fontFamily: Fonts.fontSemiBold,
                    color: CustomColors.light_blue),
              ),
              const Divider(),
              const SizedBox(
                height: 10,
              ),
              itemService(Strings.date, "2020-12-24"),
              itemService(Strings.service, "kk uajuq"),
              itemService(Strings.hour, "kk uajuq"),
              itemService(Strings.zone, "kk uajuq"),
              const SizedBox(
                height: 20,
              ),
              itemService(Strings.neighborhood, "2020-12-24"),
              itemService(Strings.location, "kk uajuq"),
              itemService(Strings.innerLock, "kk uajuq"),
              const SizedBox(
                height: 10,
              ),
              itemService(Strings.indications,
                  "kk uajuq hìohiow  ++qw+9ey  aYD+ìoyaD90 d +A9D +90d9WQD +a d9d90qw 0yqwdy9"),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget listItemsOtherActivities() {
    return ListView.builder(
      itemCount: 3,
      padding: const EdgeInsets.only(top: 8),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (_, int index) {
        return itemOtherActivities();
      },
    );
  }

  Widget itemOtherActivities() {
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(5)),
              child: FadeInImage.assetNetwork(
                fit: BoxFit.cover,
                placeholder: '',
                image:
                    'https://www.milideas.net/wp-content/uploads/colores-relajantes-dormitorio-640x480.jpg',
                height: 55,
                width: 60,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            const Text(
              "Cocinar",
              style: TextStyle(
                  fontSize: 17,
                  fontFamily: Fonts.fontBook,
                  color: CustomColors.dark_blue_300),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        const Divider(),
      ],
    );
  }

  Widget listItemsExtraBenefits() {
    return ListView.builder(
      itemCount: 3,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 5),
      shrinkWrap: true,
      itemBuilder: (_, int index) {
        return itemExtraBenefit();
      },
    );
  }

  Widget itemExtraBenefit() {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          Image.asset(
            "assets/imgs/ic_star_discount.png",
            width: 20,
            height: 20,
          ),
          const SizedBox(
            width: 10,
          ),
          const Text(
            "Cocinar",
            style: TextStyle(
                fontSize: 17,
                fontFamily: Fonts.fontBook,
                color: CustomColors.dark_blue_300),
          ),
        ],
      ),
    );
  }

  Widget sectionOtherActivities() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          color: Colors.white),
      child: SizedBox(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                Strings.otherActivities,
                style: TextStyle(
                    fontSize: 19,
                    fontFamily: Fonts.fontSemiBold,
                    color: CustomColors.dark_blue_300),
              ),
              listItemsOtherActivities(),
              const Text(
                Strings.extraBenefits,
                style: TextStyle(
                    fontSize: 19,
                    fontFamily: Fonts.fontSemiBold,
                    color: CustomColors.dark_blue_300),
              ),
              listItemsExtraBenefits()
            ],
          ),
        ),
      ),
    );
  }

  Widget sectionComments() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          color: Colors.white),
      child: SizedBox(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    "assets/imgs/ic_faq.png",
                    width: 20,
                    height: 20,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text(
                    Strings.commentsAdditional,
                    style: TextStyle(
                        fontSize: 19,
                        fontFamily: Fonts.fontSemiBold,
                        color: CustomColors.dark_blue_300),
                  ),
                ],
              ),
              const Divider(),
              const Text(
                "Cocinar ´´doAHOAPDH D OA aou coasu csa  O XUOAPUDASPDU   ouop us cusw0c  aò du``u d0qu   du0u d0qwu d0qw  0du0qwud0qwd",
                style: TextStyle(
                    fontSize: 17,
                    fontFamily: Fonts.fontBook,
                    color: CustomColors.dark_blue_300),
              )
            ],
          ),
        ),
      ),
    );
  }
}
