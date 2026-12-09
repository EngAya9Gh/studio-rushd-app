import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// The studio's tools, in the order the designs list them.
enum ToolKind {
  deck,
  post,
  shoot,
  video,
  film,
  plan,
  catalog,
  brand
  ;

  String get illustration => 'assets/illustrations/$name.svg';
}

/// The drawing that shows what a tool makes (from the designs' "Art"
/// component). Decorative: screen readers skip it.
class ToolArt extends StatelessWidget {
  const ToolArt(this.kind, {required this.width, super.key});

  final ToolKind kind;
  final double width;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    kind.illustration,
    width: width,
    height: width * 3 / 4,
    excludeFromSemantics: true,
  );
}
