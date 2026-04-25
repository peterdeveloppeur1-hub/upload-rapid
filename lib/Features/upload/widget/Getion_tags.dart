import 'package:flutter/material.dart';

class TagsGestion extends StatefulWidget {
  final List<String> initialTags;
  final Function(List<String>) onTagsChanged;

  const TagsGestion({
    super.key,
    required this.initialTags,
    required this.onTagsChanged,
  });

  @override
  State<TagsGestion> createState() => _TagsGestionState();
}

class _TagsGestionState extends State<TagsGestion> {
  late List<String> _tags;
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _tags = List.from(widget.initialTags);
  }

  @override
  // Nan TagsGestion, ranje didUpdateWidget la konsa:
  @override
  void didUpdateWidget(covariant TagsGestion oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Nou tcheke si lis la chanje (nou konpare kontni an, pa sèlman referans lan)
    bool lisChanje =
        widget.initialTags.length != oldWidget.initialTags.length ||
        widget.initialTags.join(',') != oldWidget.initialTags.join(',');

    if (lisChanje) {
      setState(() {
        _tags = List.from(widget.initialTags);
      });
    }
  }

  int get _totalCharacters => _tags.join(',').length;

  void _updateParent() => widget.onTagsChanged(_tags);

  void _addTag(String value) {
    final cleanValue = value.trim();
    if (cleanValue.isNotEmpty && !_tags.contains(cleanValue)) {
      if (_totalCharacters + cleanValue.length + 1 <= 500) {
        setState(() {
          _tags.add(cleanValue);
        });
        _updateParent();
      }
    }
    _controller.clear();
  }

  void _handleInputChange(String value) {
    if (value.contains(',')) {
      List<String> splitTags = value.split(',');
      for (var tag in splitTags) {
        _addTag(tag);
      }
    }
  }

  void _removeTag(int index) {
    setState(() {
      _tags.removeAt(index);
    });
    _updateParent();
  }

  void _clearAll() {
    setState(() {
      _tags.clear();
    });
    _updateParent();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () => _focusNode.requestFocus(),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(minHeight: 100),
            decoration: BoxDecoration(
              border: Border.all(
                color: _totalCharacters > 500
                    ? Colors.red
                    : Colors.grey.shade400,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ..._tags.asMap().entries.map((entry) {
                  return Container(
                    padding: const EdgeInsets.only(
                      left: 8,
                      right: 4,
                      top: 4,
                      bottom: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2F2F2),
                      borderRadius: BorderRadius.circular(2),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(entry.value, style: const TextStyle(fontSize: 14)),
                        const SizedBox(width: 4),
                        // Bouton Close sou chak tag
                        InkWell(
                          onTap: () => _removeTag(entry.key),
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),

                // Ranplase pati IntrinsicWidth la ak sa a:
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    minWidth: 80,
                  ), // Bay TextField la yon lajè de baz
                  child: IntrinsicWidth(
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      onChanged: _handleInputChange,
                      onSubmitted: (value) => _addTag(value),
                      decoration: const InputDecoration(
                        hintText: 'Add tag...',
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.symmetric(vertical: 4),
                      ),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Footer: Counter ak bouton Efase Tout
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton(
                onPressed: _tags.isEmpty ? null : _clearAll,
                child: const Text(
                  'CLEAR ALL',
                  style: TextStyle(color: Colors.blue, fontSize: 12),
                ),
              ),
              Text(
                '$_totalCharacters / 500',
                style: TextStyle(
                  fontSize: 12,
                  color: _totalCharacters > 500
                      ? Colors.red
                      : Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
