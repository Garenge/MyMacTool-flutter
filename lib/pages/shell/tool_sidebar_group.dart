import 'package:flutter/material.dart';

import 'tool_catalog.dart';
import 'tool_sidebar_item.dart';

class ToolSidebarGroup extends StatelessWidget {
  const ToolSidebarGroup({
    super.key,
    required this.tools,
    required this.compact,
    required this.selectedTool,
    required this.itemKeys,
    required this.onToolSelected,
  });

  final List<ToolDefinition> tools;
  final bool compact;
  final ToolItem selectedTool;
  final Map<ToolItem, GlobalKey> itemKeys;
  final ValueChanged<ToolItem> onToolSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < tools.length; index += compact ? 2 : 1)
          Padding(
            padding: EdgeInsets.only(bottom: compact ? 4 : 2),
            child: compact && index + 1 < tools.length
                ? Row(
                    children: [
                      Expanded(child: _buildItem(tools[index])),
                      const SizedBox(width: 6),
                      Expanded(child: _buildItem(tools[index + 1])),
                    ],
                  )
                : _buildItem(tools[index]),
          ),
      ],
    );
  }

  Widget _buildItem(ToolDefinition tool) {
    return ToolSidebarItem(
      key: itemKeys[tool.tool],
      definition: tool,
      compact: compact,
      selected: tool.tool == selectedTool,
      onTap: () => onToolSelected(tool.tool),
    );
  }
}
