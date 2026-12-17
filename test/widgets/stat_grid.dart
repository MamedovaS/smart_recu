import 'package:material_ui/material_ui.dart';
import 'package:smart_recu/widgets/stat_tile.dart';

/// Two column grid of [StatTile]s that adapts to the available width.
class StatGrid extends StatelessWidget {
  const StatGrid({required this.tiles, super.key});

  final List<StatTile> tiles;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final double width = (constraints.maxWidth - 12) / 2;
        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: <Widget>[
            for (final StatTile tile in tiles)
              SizedBox(width: width, child: tile),
          ],
        );
      },
    );
  }
}
