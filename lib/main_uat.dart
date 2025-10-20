import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app.dart';
import 'config.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env.uat");
  await initialSetup(UatConfig());
}

class UatConfig extends BaseConfig {
  UatConfig()
    : super(
        flavor: AppFlavor.uat,
        httpConnectTimeout: 15000,
        httpSendTimeout: 15000,
        httpReceiveTimeout: 15000,
      );
}
