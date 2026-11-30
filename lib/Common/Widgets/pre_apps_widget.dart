import 'package:flutter/material.dart';

import '../utils.dart';
import 'custom_list_tile.dart';

class AppsWidget extends StatelessWidget {
  const AppsWidget({
    super.key,
    required this.title,
    required this.leadingIcon,
    required this.link,
    this.color,
    this.textColor,
    this.onTap,
  });
  final String title;
  final String leadingIcon;
  final String link;
  final Color? color;
  final Color? textColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return CustomListTile(
        color: color,
        child: ListTile(
          title: Text(
            title,
            style: textColor != null ? TextStyle(color: textColor) : null,
          ),
          leading: Padding(
            padding: const EdgeInsets.all(4.0),
            child: ClipRRect(
                borderRadius: BorderRadius.circular(50),
                child: Image.asset(leadingIcon)),
          ),
          trailing: Icon(
            Icons.chevron_right_rounded,
            size: 30,
            color: textColor,
          ),
          onTap: () async {
            onTap?.call();
            await Utils.openUrl(link);
          },
        ));
  }
}
