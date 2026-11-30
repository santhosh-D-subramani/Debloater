// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:systemappremover/l10n/app_localizations.dart';
//
// import '../../../../Common/custom_icons.dart';
// import 'app_icon_provider.dart';
// const List<String> iconNames=[
//   'Pongal Icon',
//   'Diwali Icon',
//   'Christmas Icon',
//   'Default Icon',
// ];
//
// class AppIconScreen extends ConsumerStatefulWidget {
//   const AppIconScreen({super.key});
//
//   @override
//   ConsumerState createState() => _AppIconScreenState();
// }
//
// class _AppIconScreenState extends ConsumerState<AppIconScreen> {
//
//   @override
//   void initState() {
//     super.initState();
//   }
//   @override
//   Widget build(BuildContext context) {
//     final iconState = ref.watch(iconStateProvider);
//
//     var translation = AppLocalizations.of(context);
// return Scaffold(
//       appBar: AppBar(title: Text(translation!.appIconTitle),),
//       body: SingleChildScrollView(
//         child: Center(
//           child: Column(
//             children: <Widget>[
//
//               if (!iconState.isSupported) ...[
//                  Text(translation.appIconNotSupported),
//                 const SizedBox(height: 8),
//               ],
//               Opacity(
//                 opacity: iconState.isSupported ? 1 : .5,
//                 child: Padding(
//                   padding:
//                   const EdgeInsetsDirectional.symmetric(horizontal: 24),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       _buildIcon(ref, CustomIcons.pongalIcon,0),
//                       const SizedBox(width: 8),
//                       _buildIcon(ref, CustomIcons.diwaliIcon,1),
//                       const SizedBox(width: 8),
//                       _buildIcon(ref, CustomIcons.christmasIcon,2),
//                       const SizedBox(width: 8),
//                       _buildIcon(ref, CustomIcons.defaultIcon,3),
//                     ],
//                   ),
//                 ),
//               ),
//               // const Spacer(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//   Widget _buildIcon(WidgetRef ref, CustomIcon icon,int index) {
//     final iconState = ref.watch(iconStateProvider);
//     final notifier = ref.read(iconStateProvider.notifier);
//     final border = BorderRadius.circular(8.0);
//
//     return InkWell(
//       borderRadius: border,
//       onTap: iconState.isSupported ? () => notifier.changeIcon(icon) : null,
//       child:
//
//
//       Card(
//         shape: icon == iconState.currentIcon ? _buildBorder(border) : null,
//         child: Padding(
//           padding: const EdgeInsets.all(4.0),
//           child: Row(
//             children: [
//               _buildPreviewIcon(
//                 icon,
//               ),
//               Text(iconNames[index]),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   OutlinedBorder _buildBorder(BorderRadius borderRadius) {
//     return RoundedRectangleBorder(
//       borderRadius: borderRadius,
//       side: const BorderSide(
//         color: Colors.blue,
//         width: 4.0,
//       ),
//     );
//   }
//
//   Widget _buildPreviewIcon(CustomIcon icon, {double size = 150}) {
//     return ClipRRect(
//       borderRadius: BorderRadius.circular(8),
//       child: Image.asset(
//         icon.previewPath,
//         fit: BoxFit.contain,
//         width: size,
//         height: size,
//       ),
//     );
//   }
// }
//
