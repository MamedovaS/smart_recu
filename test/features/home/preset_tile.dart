import 'package:material_ui/material_ui.dart';

class PresetTile extends StatelessWidget {
  const PresetTile({
    required this.name,
    required this.speed,
    this.onTap,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  final String name;
  final int speed;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.tune),
        title: Text(name),
        subtitle: Text('Speed $speed%'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (onEdit != null)
              IconButton(
                tooltip: 'Edit',
                icon: const Icon(Icons.edit_outlined),
                onPressed: onEdit,
              ),
            if (onDelete != null)
              IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline),
                onPressed: onDelete,
              ),
          ],
        ),
      ),
    );
  }
}
