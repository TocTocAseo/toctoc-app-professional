

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as map;
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:toc_toc_prof/src/Services/controller_order.dart';
import 'package:toc_toc_prof/src/models/address.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class LocationOrderPage extends StatefulWidget {
  final Address address;

  const LocationOrderPage({Key? key, required this.address}) : super(key: key);

  @override
  State<LocationOrderPage> createState() => _LocationOrderPageState();
}

class _LocationOrderPageState extends State<LocationOrderPage> {
  late map.GoogleMapController mapController;
  late map.LatLng location;
  BitmapDescriptor? _markerIcon;
  final controllerOrder = Get.put(ControllerOrder());

  @override
  void initState() {
    location = map.LatLng(double.parse(widget.address.latitude!), double.parse(widget.address.longitude!));
    controllerOrder.listMarkerLocation.clear();

    WidgetsBinding.instance!.addPostFrameCallback((_) {
      _createMarkerImageFromAsset(context);
    });
    super.initState();
  }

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
          const SizedBox(
            height: 25,
          ),
          const Text(
            Strings.howGoToService,
            style: TextStyle(
                fontSize: 19,
                fontFamily: Fonts.fontSemiBold,
                color: CustomColors.dark_blue_300),
          ),

          Container(
            decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(15))),
            margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Lottie.asset(
                    'assets/lottie/location.json',
                    width: 55,
                    height: 55,
                    fit: BoxFit.fill,
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        const Text(
                          Strings.addressService,
                          style: TextStyle(
                              fontSize: 16,
                              fontFamily: Fonts.fontSemiBold,
                              color: CustomColors.dark_blue_300),
                        ),
                        Text(
                          addressClient(widget.address),
                          style: const TextStyle(
                              fontSize: 16,
                              fontFamily: Fonts.fontSemiBold,
                              color: CustomColors.dark_blue_300),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          const Divider(),
          Container(
            width: double.infinity,
            height: 230,
            margin: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(10))
            ),
            child: Obx(()=> Padding(
                padding: const EdgeInsets.all(10),
                child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(10)),
                  child: map.GoogleMap(
                    rotateGesturesEnabled: false,
                    zoomGesturesEnabled: false,
                    zoomControlsEnabled: false,
                    scrollGesturesEnabled: false,
                    onMapCreated: _onMapCreated,
                    initialCameraPosition: map.CameraPosition(
                      target:location,
                      zoom: 15,
                    ),
                    markers: Set.from(controllerOrder.listMarkerLocation),
                  ),
                ),
              ),
            ),
          ),
          const Divider(),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                itemActionRoute("ic_maps.png", Strings.googleMaps,(){
                 openGoogleMaps(widget.address.latitude??'', widget.address.longitude??'');
                }),
                itemActionRoute("ic_waze.png", Strings.waze,(){
                  openWAZE(widget.address.latitude??'', widget.address.longitude??'');
                })
              ],
            ),
          )
        ],
      ),
    );
  }

  void _onMapCreated(map.GoogleMapController controller) {
    mapController = controller;
  }

  Future<void> _createMarkerImageFromAsset(BuildContext context) async {
    if (_markerIcon == null) {
      final ImageConfiguration imageConfiguration =
      createLocalImageConfiguration(context, size:const Size.fromWidth(40));
      BitmapDescriptor.fromAssetImage(
          imageConfiguration, 'assets/imgs/ic_pin.png')
          .then(_updateBitmap);
    }
  }

  void _updateBitmap(BitmapDescriptor bitmap) {
      _markerIcon = bitmap;
      map.MarkerId markerId = const map.MarkerId('1');
      map.Marker marker = map.Marker(markerId: markerId, icon: _markerIcon!, position: location);
      controllerOrder.listMarkerLocation.add(marker);
  }

  Widget itemActionRoute(String icon, String label,Function action){
    return InkWell(
      onTap: ()=>action(),
      child: Column(
        children: [
          Image.asset("assets/imgs/$icon",width: 55,),
          Text(
            label,
            style: const TextStyle(
                fontSize: 16,
                fontFamily: Fonts.fontSemiBold,
                color: CustomColors.dark_blue_300),
          )
        ],
      ),
    );
  }
}
