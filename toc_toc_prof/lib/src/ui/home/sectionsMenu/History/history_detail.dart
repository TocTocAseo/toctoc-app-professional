import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/models/history/history_item.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';


class HistoryDetail extends StatefulWidget {
  final HistoryItems historyItems ;
   const HistoryDetail({Key? key, required this.historyItems}) : super(key: key);

  @override
  State<HistoryDetail> createState() => _HistoryDetailState();
}

class _HistoryDetailState extends State<HistoryDetail> {
  final controllerHistory = Get.put(HistoryItems());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              appBarCustom(
                  context,
                  Strings.history,
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const IconButton(
                      icon:  Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.transparent,
                      ),
                      onPressed: null)),
            ],
          ),
          HistoryOrder(context)
        ],
      ),
    );
  }
  Widget HistoryOrder(BuildContext context){
    return AnimationLimiter(
        child: detailHistory()
    );
  }
  Widget detailHistory() {
    return Obx(
        () => Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children:  [
              Container(
                decoration:  BoxDecoration(
                 color: CustomColors.white,
                  borderRadius: BorderRadius.circular(10)
                ),
              )
            ],
          ),
        )
    );
  }
}
