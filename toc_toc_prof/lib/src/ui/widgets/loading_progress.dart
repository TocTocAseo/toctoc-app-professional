import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';


class LoadingProgress extends StatefulWidget{
  const LoadingProgress({Key? key}) : super(key: key);

  @override
  _LoadingProgressState createState() => _LoadingProgressState();
}

class _LoadingProgressState extends State<LoadingProgress> with TickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _controller = AnimationController(vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
   return WillPopScope(
     onWillPop: () async => false,
     child: Scaffold(
       backgroundColor: Colors.black.withOpacity(.5),
       body: SizedBox(
         height: MediaQuery.of(context).size.height,
         child: Center(
           child:loadingWidget(_controller)
         ),
       ),
     ),
   );
  }
}