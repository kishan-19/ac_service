import 'package:ac_service/constant/colors.dart';
import 'package:flutter/material.dart';

import '../model/CommonModel.dart';
import 'common_widget.dart';

class CommonPopupMenu extends StatelessWidget {
  final List<CommonMenuItem> items;
  final Function(int value) onSelected;

  const CommonPopupMenu({
    super.key,
    required this.items,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24,
      width: 20,
      child: PopupMenuButton<int>(
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(),
        position: PopupMenuPosition.under,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        icon: Icon(Icons.more_vert, size: 20, color: black,),
        onSelected: onSelected,
        itemBuilder: (context) {
          return items.map<PopupMenuEntry<int>>((item) {
            if (item.value == -1)
            {
              return const PopupMenuDivider(height: 0.5, color: grayLightColor,);
            }
            return PopupMenuItem<int>(
              value: item.value,
              height: 0,
              padding: EdgeInsets.zero,
              child: Container(
                padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8, right: 16),
                child: Row(
                  children: [
                    Visibility(
                      visible: item.image != null,
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        child: Image.asset(item.image ?? "", height: 16, width: 16, color: item.color,),
                      ),
                    ),
                    Text(
                      item.title,
                      style: getMediumTextStyle(fontSize: 14, color: item.color ?? blackLight),
                    )
                  ],
                ),
              ),
            );
          }).toList();
        },
      ),
    );
  }
}
