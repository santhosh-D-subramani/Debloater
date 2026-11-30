import 'package:flutter/material.dart';
import 'package:flutter_app_info/flutter_app_info.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'custom_list_tile.dart';
import 'package:systemappremover/l10n/app_localizations.dart';

class AppLogo extends ConsumerWidget {
  final bool withText;
  final bool withVersion;
  final double width;
  final double height;
  const AppLogo( {super.key,this.width = 100, this.height = 100, required this.withText, required this.withVersion});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final iconState = ref.watch(iconStateProvider);
     var translation = AppLocalizations.of(context);
    final info = AppInfo.of(context);
    final logo = CustomListTile(
      child: ColorFiltered(
        colorFilter: ColorFilter.mode(
          Theme.of(context).colorScheme.primary,
          BlendMode.srcATop,
        ),
        child: Image.asset(
          'assets/logo.png',
          width: width,
          height: height,
        ),
      ),
    );

    if (withText || withVersion) {
      return Column(
        children: [
          logo,
          if (withText)
             Text(
              translation!.appTitle,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          if (withVersion)
            Text(
              translation!.aboutPageVersion(info.package.versionWithoutBuild.toString()),
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
        ],
      );
    } else {
      return logo;
    }
  }
}
