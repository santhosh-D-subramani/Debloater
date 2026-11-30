
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Model/sponsor_model.dart';

final sponsorsListProvider = StateProvider<List<SponsorModel>>((ref) {
  return [];
});