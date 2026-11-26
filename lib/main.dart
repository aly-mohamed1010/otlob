import 'package:flutter/material.dart';
import 'package:otlob/core/utils/cache/cache_helper.dart';
import 'package:otlob/otlob_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CacheHelper.init();

  runApp(const Otlob());
}
