import 'package:flutter/material.dart';

import 'tool_catalog.dart';

class ToolSidebarItem extends StatelessWidget {
  const ToolSidebarItem({
    super.key,
    required this.definition,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  final ToolDefinition definition;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final foreground = selected
        ? const Color(0xFF11212D)
        : const Color(0xFFE5EDF3);
    return Tooltip(
      message: definition.title,
      child: Material(
        color: selected ? const Color(0xFFEAF7F6) : const Color(0xFF1C3342),
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          hoverColor: const Color(0x227DA9BC),
          child: SizedBox(
            height: compact ? 34 : 38,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 12),
              child: Row(
                children: [
                  Icon(definition.icon, color: foreground, size: 18),
                  SizedBox(width: compact ? 6 : 10),
                  Expanded(
                    child: Text(
                      compact ? definition.shortTitle : definition.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: foreground,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        fontSize: compact ? 13 : 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
