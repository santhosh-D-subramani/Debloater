// import 'package:flutter_app_icon_changer/flutter_app_icon_changer.dart';
//
// /// A class containing static instances of custom icons.
// class CustomIcons {
//   /// The purple icon instance.
//   static final pongalIcon = PongalIcon();
//
//   /// The red icon instance.
//   static final diwaliIcon = DiwaliIcon();
//
//   static final christmasIcon = ChristmasIcon();
//
//   /// The default icon instance.
//   static final defaultIcon = DefaultIcon();
//
//   /// A list of all available [CustomIcon] instances.
//   static final List<CustomIcon> list = [
//     CustomIcons.pongalIcon,
//     CustomIcons.diwaliIcon,
//     CustomIcons.christmasIcon,
//     CustomIcons.defaultIcon,
//   ];
// }
//
// /// A sealed class representing a custom app icon with a preview path.
// ///
// /// This class cannot be extended outside of its library.
// sealed class CustomIcon extends AppIcon {
//   /// The file path to the preview image of the icon.
//   final String previewPath;
//
//   CustomIcon({
//     required this.previewPath,
//     required super.iOSIcon,
//     required super.androidIcon,
//     required super.isDefaultIcon,
//   });
//
//   /// Creates a [CustomIcon] instance from a string [icon] name.
//   ///
//   /// Returns the corresponding [CustomIcon] if found;
//   /// Otherwise, returns the default icon.
//   factory CustomIcon.fromString(String? icon) {
//     if (icon == null) return CustomIcons.defaultIcon;
//
//     return CustomIcons.list.firstWhere(
//       (e) => e.iOSIcon == icon || e.androidIcon == icon,
//       orElse: () => CustomIcons.defaultIcon,
//     );
//   }
// }
//
// /// A final class representing the red custom icon.
// final class ChristmasIcon extends CustomIcon {
//   ChristmasIcon()
//       : super(
//     iOSIcon: 'AppIcon1',
//     androidIcon: 'MainActivityAliasChristmas',
//     previewPath: 'assets/icons/ic_launcher_christmas.png',
//     isDefaultIcon: false,
//   );
// }
// /// A final class representing the red custom icon.
// final class DiwaliIcon extends CustomIcon {
//   DiwaliIcon()
//       : super(
//           iOSIcon: 'AppIcon1',
//           androidIcon: 'MainActivityAliasDiwali',
//           previewPath: 'assets/icons/ic_launcher_diwali.png',
//           isDefaultIcon: false,
//         );
// }
//
// /// A final class representing the purple custom icon.
// final class PongalIcon extends CustomIcon {
//   PongalIcon()
//       : super(
//           iOSIcon: 'AppIcon2',
//           androidIcon: 'MainActivityAliasPongal',
//           previewPath: 'assets/icons/ic_launcher_pongal.png',
//           isDefaultIcon: false,
//         );
// }
//
// /// A final class representing the default app icon.
// final class DefaultIcon extends CustomIcon {
//   DefaultIcon()
//       : super(
//           iOSIcon: 'AppIcon',
//           androidIcon: 'MainActivity',
//           previewPath: 'assets/logo.png',
//           isDefaultIcon: true,
//         );
// }
