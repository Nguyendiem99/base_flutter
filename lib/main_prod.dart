import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app.dart';
import 'config.dart';

Future<void> main() async {
  await dotenv.load(fileName: ".env.prod");
  await initialSetup(ProdConfig());
}

class ProdConfig extends BaseConfig {
  ProdConfig() : super(flavor: AppFlavor.prod);
}
