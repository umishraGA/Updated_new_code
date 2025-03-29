import 'package:flutter/material.dart';

import '../screens/spiritual_screen.dart';

class SpiritualRoutes {
  static const String spiritual = '/spiritual';

  static Map<String, WidgetBuilder> getRoutes() {
    return {
      spiritual: (context) => const SpiritualScreen(),
    };
  }
}
