import 'package:flutter/material.dart';

import 'src/app.dart';
import 'src/injection_container.dart';

void main() {
  final dependencies = InjectionContainer.create();

  runApp(TaskPlannerApp(dependencies: dependencies));
}
