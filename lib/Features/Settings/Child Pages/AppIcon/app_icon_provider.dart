//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_app_icon_changer/flutter_app_icon_changer.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../../../../Common/custom_icons.dart';
//
// class IconStateNotifier extends StateNotifier<IconState> {
//   final FlutterAppIconChangerPlugin _iconChangerPlugin;
//
//   IconStateNotifier(this._iconChangerPlugin)
//       : super(IconState(CustomIcons.defaultIcon, false)) {
//     _initialize();
//   }
//
//   Future<void> _initialize() async {
//     final isSupported = await _iconChangerPlugin.isSupported();
//     if (isSupported) {
//       final currentIcon = await _iconChangerPlugin.getCurrentIcon();
//       state = state.copyWith(
//         isSupported: true,
//         currentIcon: CustomIcon.fromString(currentIcon),
//       );
//     }
//   }
//
//   Future<void> changeIcon(CustomIcon icon) async {
//     try {
//       await _iconChangerPlugin.changeIcon(icon.currentIcon);
//       state = state.copyWith(currentIcon: icon);
//     } on PlatformException catch (e) {
//       debugPrint("Failed to change icon: '${e.message}'.");
//     }
//   }
// }
//
// // State class to hold the icon state
// class IconState {
//   final CustomIcon currentIcon;
//   final bool isSupported;
//
//   IconState(this.currentIcon, this.isSupported);
//
//   IconState copyWith({
//     CustomIcon? currentIcon,
//     bool? isSupported,
//   }) {
//     return IconState(
//       currentIcon ?? this.currentIcon,
//       isSupported ?? this.isSupported,
//     );
//   }
// }
//
// // Provider for the IconStateNotifier
// final iconStateProvider =
// StateNotifierProvider<IconStateNotifier, IconState>((ref) {
//   return IconStateNotifier(FlutterAppIconChangerPlugin(
//     iconsSet: CustomIcons.list,
//   ));
// });