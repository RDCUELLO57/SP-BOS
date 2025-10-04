import 'package:spbos/app/app.dart';
import 'package:spbos/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App(production: true));
}
