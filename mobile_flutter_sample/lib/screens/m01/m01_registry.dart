import '../../models/screen_spec.dart';
import 'm01_part1.dart';
import 'm01_part2.dart';
import 'm01_part3.dart';
import 'm01_part4.dart';
import 'm01_part5.dart';

final List<ScreenSpec> m01Screens = [
  ...buildM01Part1Screens(),
  ...buildM01Part2Screens(),
  ...buildM01Part3Screens(),
  ...buildM01Part4Screens(),
  ...buildM01Part5Screens(),
];
