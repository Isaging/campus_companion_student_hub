// This Flutter version puts Material widgets in the material_ui package.
import 'package:material_ui/material_ui.dart';

/// Displays an interactive Quick List section where the student can enter
/// items and add them to a dynamic list.
///
/// Member 1 can place `const QuickListSection()` directly inside the
/// main screen's scrollable Column.
class QuickListSection extends StatefulWidget {
  const QuickListSection({super.key});

  @override
  State<QuickListSection> createState() => _QuickListSectionState();
}

class _QuickListSectionState extends State<QuickListSection> {
  final TextEditingController _controller = TextEditingController();
  final List<String> _items = <String>[];

  @override
  void dispose() {
    // Always dispose controllers when the widget is removed from the tree.
    _controller.dispose();
    super.dispose();
  }

  /// Validates the input with trim(), adds non-empty text via setState(),
  /// and clears the text field afterward.
  void _addItem() {
    final String text = _controller.text.trim();
    if (text.isEmpty) {
      return;
    }

    setState(() {
      _items.add(text);
    });
    _controller.clear();
  }

  void _removeItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section header with icon, title, and live item count.
            Row(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: colorScheme.primaryContainer,
                  foregroundColor: colorScheme.onPrimaryContainer,
                  child: const Icon(Icons.list_alt),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Quick List',
                        style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${_items.length} ${_items.length == 1 ? 'item' : 'items'}',
                        style: textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 24),

            // Input row: TextField with "Enter Item" hint + ADD button.
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _addItem(),
                    decoration: const InputDecoration(
                      hintText: 'Enter Item',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: _addItem,
                  child: const Text('ADD'),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Empty-state prompt when no items have been added yet.
            if (_items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  'No items yet. Type an item above and tap ADD.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),

            // shrinkWrap + NeverScrollableScrollPhysics let this list sit safely
            // inside Member 1's outer SingleChildScrollView without scroll errors.
            ListView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 14,
                    backgroundColor: colorScheme.secondaryContainer,
                    foregroundColor: colorScheme.onSecondaryContainer,
                    child: Text(
                      '${index + 1}',
                      style: textTheme.labelSmall,
                    ),
                  ),
                  title: Text(_items[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: 'Remove item',
                    onPressed: () => _removeItem(index),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
