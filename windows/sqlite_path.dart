import 'dart:io';
import 'dart:isolate';

Future<void> main() async {
  final dll = await Isolate.resolvePackageUri(
    Uri.parse('package:sqflite_common_ffi/src/windows/sqlite3.dll'),
  );
  if (dll == null) exit(1);
  stdout.write(dll.toFilePath());
}
