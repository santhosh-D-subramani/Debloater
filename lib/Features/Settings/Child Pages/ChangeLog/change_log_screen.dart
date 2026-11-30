// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart' show rootBundle;
// import 'package:flutter_markdown/flutter_markdown.dart';
// import 'package:systemappremover/l10n/app_localizations.dart';
//
// class ChangelogPage extends StatelessWidget {
//   const ChangelogPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//  var translation = AppLocalizations.of(context)!;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(translation.changelogTitle),
//       ),
//       body: FutureBuilder(
//         future: rootBundle.loadString('assets/CHANGELOG.md'), // ignore: discarded_futures
//         builder: (context, data) {
//           if (!data.hasData) {
//             return Container();
//           }
//           return Markdown(
//             padding: EdgeInsets.only(
//               left: 15,
//               right: 15,
//               top: 15,
//               bottom: 15 + MediaQuery.of(context).padding.bottom,
//             ),
//             data: data.data!,
//           );
//         },
//       ),
//     );
//   }
// }