import 'dart:typed_data';

import 'package:gal/gal.dart';

Future<void> saveQrImage(Uint8List bytes, String name) {
  return Gal.putImageBytes(bytes, name: name);
}
