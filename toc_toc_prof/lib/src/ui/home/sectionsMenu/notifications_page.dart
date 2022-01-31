import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/provider_notification.dart';
import 'package:toc_toc_prof/src/models/notification/notification_professional.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/back_handle.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/singleton.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class NotificationsPage extends StatefulWidget {

  const NotificationsPage({Key? key}) : super(key: key);

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final controllerNotification = Get.put(ProviderNotifications());
  bool hasData = true;
 // var listNotification = <ItemsNotifications>[];
  @override
  void initState() {
    getNotification();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;

    return Scaffold(
      body: WillPopScope(
        onWillPop: backHandle.callToast,
        child: Column(
          children: [
            appBarCustom(
                context,
                Strings.notifications,
                IconButton(
                  icon: Image.asset(
                    changeIcon(),
                    width: 30,
                  ),
                  onPressed: () => {
                if(Navigator.canPop(context)){
                  Navigator.pop(context)
                }else{
                  ZoomDrawer.of(context)!.toggle()
                }

                  },
                ),
                const IconButton(
                    icon: Icon(
                      Icons.menu,
                      color: Colors.transparent,
                    ),
                    onPressed: null)),
            hasData
                ? hasNotifications(context)
                : isEmpty(context, Strings.ohNo, Strings.noData)
          ],
        ),
      ),
    );
  }

  Widget hasNotifications(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      child: ListItemOrder()
    );
  }
  Widget ListItemOrder (){
    return Obx(
            () => controllerNotification.listNotification.isEmpty?emptyNotification():ListView.builder(
                padding: const EdgeInsets.only(top: 20),
                itemCount: controllerNotification.listNotification.length,
                itemBuilder: (BuildContext context, int index) {
                  return itemOrder(context, controllerNotification.listNotification[index]);
                }),
    );

  }
  Widget emptyNotification(){
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(left: 15,right: 15,top: 15),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          )
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Image.asset( "assets/imgs/ic_empty.png",
            width: 150,
            fit: BoxFit.fill,),
          const SizedBox(height: 30,),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            child: const Text(
              Strings.noOrder,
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
    );
  }
  changeIcon(){
    if(Navigator.canPop(context)){
      var icon =  "assets/imgs/ic_arrow_back.png";
      return icon;
    }else{
      var icon =  "assets/imgs/ic_menu.png";
      return icon;
    }
  }

  Widget itemOrder(BuildContext context, ItemsNotifications itemsNotifications) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        color: CustomColors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                Strings.tocTocInfo,
                style: TextStyle(
                    color: CustomColors.notification_blue,
                    fontSize: 20,
                    fontFamily: Fonts.fontSemiBold),
              ),
              const SizedBox(
                height: 5,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width*0.50,
                    child: Text(
                      itemsNotifications.message??"",
                      maxLines: 3,
                      style: const TextStyle(
                          color: CustomColors.notification_blue,
                          fontSize: 17,
                          fontFamily: Fonts.fontBook),
                    ),
                  ),
                  /*Option delete Notification*/
                  InkWell(
                    onTap: (){
                      deleteNotification(itemsNotifications.notifications?[0].id??0);
                    },
                    child: const Align(
                      alignment: Alignment.bottomRight,
                      child: Image(
                        image: AssetImage('assets/imgs/ic_delete.png'),
                        fit: BoxFit.cover,
                        height: 30, width: 30,
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  void getNotification() {
    checkConnection().then((value) async {
      if (value) {
        // Get professional notifications
        Future getNotification = controllerNotification.getNotifications();
        await getNotification.then((value){
         // listNotification = value;
        }, onError: (error){
          showSnackBarError(error);
        });

      } else {
        showSnackBarError(Strings.errorInternet);

        //Response
      }
    });
  }
  void deleteNotification(int id) {
    checkConnection().then((value) async {
      if (value) {
        // Get professional notifications
        Future deleteNotification = controllerNotification.deleteNotification(id.toString());
        await deleteNotification.then((value){
         if(value ==200){
           getNotification();
           showSnackBar(Strings.deleteNotification);
         }else{
           showSnackBarError(Strings.noDeleteNotification);}
        }, onError: (error){
          hasData = false;
          showSnackBarError(error);
        });

      } else {
        showSnackBarError(Strings.errorInternet);

        //Response
      }
    });
  }
}


