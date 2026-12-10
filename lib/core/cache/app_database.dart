import 'package:sembast/sembast.dart';

import 'app_database_stub.dart'
    if (dart.library.io) 'app_database_io.dart'
    if (dart.library.js_interop) 'app_database_web.dart'
    as platform;

Future<Database> openAppDatabase() => platform.openAppDatabase();
