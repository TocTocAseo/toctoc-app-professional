import 'dart:convert';

import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/controller_order.dart';
import 'package:toc_toc_prof/src/models/order.dart';
import 'package:toc_toc_prof/src/models/order/status_tracking.dart';
import 'package:toc_toc_prof/src/models/user.dart';
import 'package:toc_toc_prof/src/ui/home/menuDrawer/home_page.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/order/comment_user.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/schedule_service_page.dart';
import 'package:toc_toc_prof/src/ui/widgets/loading_progress.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';

class StatusOrderPage extends StatefulWidget {
  final Order order;

  const StatusOrderPage({Key? key, required this.order}) : super(key: key);

  @override
  State<StatusOrderPage> createState() => _StatusOrderPageState();
}

class _StatusOrderPageState extends State<StatusOrderPage> {
  final controllerOrder = Get.find<ControllerOrder>();
  List status = [1, 2, 3];

  var user = User.fromJson(jsonDecode(Preferences().dataUser));

  @override
  void initState() {
    getStatusTracking();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.dark_blue_300,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                appBar(),
                itemHeaderClient(widget.order),
                sectionStatus(),
                const SizedBox(height: 5),
                btnCustom(
                    180, Strings.comment, CustomColors.red, Colors.white,
                        () {
                          pushPageCustom(  CommentUserPage(id: widget.order.suborders![0].id,));
                    }),
              ],
            ),
            Obx(() => Visibility(
                visible: controllerOrder.isLoading.value,
                child: const LoadingProgress()))
          ],
        ),
      ),
    );
  }
  Widget appBar() {
    return Container(
      width: double.infinity,
      color: CustomColors.dark_blue_300,
      child: Stack(
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  Strings.status,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontFamily: Fonts.fontSemiBold),
                ),
              ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              IconButton(
                icon: Image.asset(
                  "assets/imgs/ic_arrow_back.png",
                  width: 40,
                ),
                onPressed: () => Get.back(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget itemHeaderClient(Order order) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          color: Colors.white),
      child: SizedBox(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
               Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(100)),
                  child: FadeInImage.memoryNetwork(
                    fit: BoxFit.fill,
                    placeholder: kTransparentImage,
                    image: user.photoUrl??
                        'assets/imgs/ic_empty.png',
                    height: 60,
                    width: 60,

                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        Strings.serviceNum + "${order.suborders![0].id ?? '0'}",
                        style: const TextStyle(
                            fontSize: 16,
                            fontFamily: Fonts.fontSemiBold,
                            color: CustomColors.dark_blue_300),
                      ),
                      Text(
                        order.client?.fullName ?? '',
                        style: const TextStyle(
                            fontSize: 16,
                            fontFamily: Fonts.fontBook,
                            color: CustomColors.dark_blue_300),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget sectionStatus() {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height*0.60,
      margin: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          color: Colors.white),
      child: SizedBox(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [listItemsStatus()],
            ),
          ),
        ),
      ),
    );
  }

  Widget itemStatusOrder(StatusTracking status, StatusTracking statusNext) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Image.asset(
              status.isActive
                  ? "assets/imgs/ic_state_active.png"
                  : "assets/imgs/ic_state_inactive.png",
              width: 40,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              status.name ?? '',
              style: TextStyle(
                  color: status.isActive
                      ? CustomColors.dark_blue_300
                      : CustomColors.gray,
                  fontFamily: Fonts.fontBook),
            )
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: DottedLine(
                dashColor: status.isActive
                    ? CustomColors.dark_blue_300
                    : CustomColors.gray,
                direction: Axis.vertical,
                lineLength: 70,
              ),
            ),
            Visibility(
              visible: status == statusNext,
              child: btnCustom(
                  140, Strings.changeSta, CustomColors.dark_blue_300, Colors.white,
                  () {
                changeStatusTracking(statusNext);
              }),
            ),
          ],
        )
      ],
    );
  }

  Widget listItemsStatus() {
    return Obx(
      () => ListView.builder(
        itemCount: controllerOrder.listStatusTrackingOrder.isEmpty
            ? 0
            : controllerOrder.listStatusTrackingOrder.length,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (_, int index) {
          return itemStatusOrder(
              controllerOrder.listStatusTrackingOrder[index],
              controllerOrder.listStatusTrackingOrder.firstWhere((status) => status.isActive == false, orElse: () => StatusTracking(id: 9,name: 'uuu') ));
        },
      ),
    );
  }

  void getStatusTracking() {
    checkConnection().then((value) async {
      if (value) {
        Future callOrders = controllerOrder.getLtsStatusTracking();
        await callOrders.then((response) {
          controllerOrder.listStatusTrackingOrder.value = validateStatusOrder(response, widget.order.suborders![0].suborderStatus!);
        }, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }

  void changeStatusTracking(StatusTracking tracking) {
    checkConnection().then((value) async {
      if (value) {

        Future callOrders = controllerOrder.changeStatusOrder(
            widget.order.client!.id!,
            widget.order.suborders![0].id.toString(),
            tracking.id.toString());
        await callOrders.then((response) {
          showSnackBar(Strings.changeStatus);
          getSuborder(
              widget.order.suborders![0].id.toString()
          );
        }, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }
  void getServices() {
    checkConnection().then((value) async {
      if (value) {
        Future callOrders = controllerOrder.getLtsOrders();
        await callOrders.then((response) {
          print (widget.order.suborders![0]);
        }, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }

  Future getSuborder(String idSuborder) async {
    checkConnection().then((value) async {

      Future callSubOrder = controllerOrder.getSuborder(idSuborder);
      await callSubOrder.then((response) {
        widget.order.suborders![0] = response[0];
        getServices();
        print(widget.order.suborders![0]);
        if(widget.order.suborders![0].suborderStatus!.id ==5){
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) => const HomePage(),
            ),
                (route) => false,
          );
         /// Navigator.pushReplacement(context, MaterialPageRoute(builder: (BuildContext context) => const ScheduleServicePage()));
        }
        getStatusTracking();
      }, onError: (error) {
        showSnackBarError(error);
      });
    });
  }
}
