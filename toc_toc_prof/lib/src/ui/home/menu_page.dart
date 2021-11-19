import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/models/data_menu.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';

class MenuPage extends StatelessWidget{
  final DataMenu currentItem;
  final ValueChanged<DataMenu> onSelectedItem;
  const MenuPage({Key? key,required this.currentItem, required this.onSelectedItem}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: CustomColors.darkBlue,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            ...getMenu().map(buildItemMenu).toList(),
            const Spacer(flex: 1,)
          ],
        ),
      ),
    );
  }

  Widget buildItemMenu(DataMenu menu){
    return SizedBox(
      width: 190,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            selected: currentItem == menu,
            selectedTileColor: Colors.white10,
            minLeadingWidth: 30,
            leading: Image.asset(menu.icon,width: 30,),//Icon(menu.icon,color: Colors.white,),
            title: Text(
                menu.title,
              maxLines: 1,
              style: const TextStyle(
                color: Colors.white,
                fontFamily: Fonts.fontSemiBold
              ),
            ),
            onTap: (){},
          ),
          Container(
            margin: const EdgeInsets.symmetric(vertical: 2),
            width: 190,
              child: const Divider(height: 1,color: Colors.white24,))
        ],
      ),
    );
  }

 

}