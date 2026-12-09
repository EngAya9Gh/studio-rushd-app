import 'package:flutter/widgets.dart';

class RushdLogo extends StatelessWidget {
  const RushdLogo({this.size = 28, super.key});

  final double size;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/images/rushd_logo.png',
    width: size,
    height: size,
    excludeFromSemantics: true,
  );
}
