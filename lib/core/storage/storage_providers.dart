import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'hive_service.dart';

final hiveServiceProvider = Provider<HiveService>(
  (ref) => throw UnimplementedError(
    'hiveServiceProvider must be overridden in main() with an initialized HiveService',
  ),
);
