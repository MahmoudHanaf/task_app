import 'dart:core';

import 'package:flutter/material.dart';

extension spaceing on num {
  SizedBox get ph => SizedBox(
        height: toDouble(),
      );
  SizedBox get pw => SizedBox(
        width: toDouble(),
      );
}
