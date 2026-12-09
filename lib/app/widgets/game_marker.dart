import 'package:material_ui/material_ui.dart';

/// Temporary markers for game elements while the app has no custom artwork.
class GameMarker extends StatelessWidget {
  const GameMarker(
    this.marker, {
    super.key,
    this.width,
    this.height,
    this.semanticLabel,
    this.excludeFromSemantics = false,
  });

  final String marker;
  final double? width;
  final double? height;
  final String? semanticLabel;
  final bool excludeFromSemantics;

  @override
  Widget build(BuildContext context) {
    final (category, name) = (marker.split('/').first, marker.split('/').last);
    final icon = switch (name) {
      'any-action' => Icons.apps,
      'erect-runestone' => Icons.landscape_outlined,
      'erect-standing-stone' => Icons.room_outlined,
      'move-knowledge-marker-forward' => Icons.menu_book,
      'move-sickle-forward' => Icons.trending_up,
      'take-provision-or-die' => Icons.casino_outlined,
      'take-and-use-mistletoe' => Icons.eco_outlined,
      'add-gem-to-amulet' => Icons.diamond_outlined,
      'take-stone-tablet' => Icons.description_outlined,
      'form-bear' => Icons.pets,
      'form-druid' => Icons.person_outline,
      'bag' => Icons.shopping_bag_outlined,
      _ => switch (category) {
        'gems' => Icons.diamond_outlined,
        'dolmens' => Icons.place_outlined,
        'images' => Icons.grid_view,
        'potions' => Icons.science_outlined,
        'tablets' => Icons.description_outlined,
        'actions' => Icons.touch_app_outlined,
        _ => Icons.extension_outlined,
      },
    };
    final color = switch (name.split('-').last) {
      'amber' => const Color(0xFFFFC107),
      'black' => const Color(0xFF424242),
      'blue' => const Color(0xFF42A5F5),
      'brown' => const Color(0xFF8D6E63),
      'green' => const Color(0xFF66BB6A),
      'mint' || 'turquoise' => const Color(0xFF80CBC4),
      'orange' => const Color(0xFFFF9800),
      'pink' => const Color(0xFFF48FB1),
      'purple' => const Color(0xFFBA68C8),
      'red' => const Color(0xFFEF5350),
      _ => null,
    };
    final number = switch (category) {
      'potions' || 'tablets' => name.split('-').last,
      _ => null,
    };

    final size = width ?? height ?? 24;
    return SizedBox(
      width: width ?? size,
      height: height ?? size,
      child: Center(
        child: number == null
            ? Icon(
                icon,
                color: color,
                size: size * 0.8,
                semanticLabel: excludeFromSemantics ? null : semanticLabel,
              )
            : Text(
                number,
                semanticsLabel: excludeFromSemantics ? null : semanticLabel,
              ),
      ),
    );
  }
}
