import 'package:flutter/widgets.dart';

/// The pointy-top hexagon of Rushd's visual language
/// (CSS `polygon(50% 0, 100% 25%, 100% 75%, 50% 100%, 0 75%, 0 25%)`).
class HexagonClipper extends CustomClipper<Path> {
  const HexagonClipper();

  @override
  Path getClip(Size size) {
    final Size(:width, :height) = size;
    return Path()
      ..moveTo(width / 2, 0)
      ..lineTo(width, height * 0.25)
      ..lineTo(width, height * 0.75)
      ..lineTo(width / 2, height)
      ..lineTo(0, height * 0.75)
      ..lineTo(0, height * 0.25)
      ..close();
  }

  @override
  bool shouldReclip(HexagonClipper oldClipper) => false;
}

/// A filled hexagon, optionally holding a child in its centre.
class Hexagon extends StatelessWidget {
  const Hexagon({
    required this.width,
    required this.height,
    this.color,
    this.gradient,
    this.child,
    super.key,
  });

  final double width;
  final double height;
  final Color? color;
  final Gradient? gradient;
  final Widget? child;

  @override
  Widget build(BuildContext context) => ClipPath(
    clipper: const HexagonClipper(),
    child: Container(
      width: width,
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, gradient: gradient),
      child: child,
    ),
  );
}
