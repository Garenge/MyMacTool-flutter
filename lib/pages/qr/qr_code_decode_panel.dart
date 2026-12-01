part of 'qr_code_tool_page.dart';

class _QrDecodePanel extends StatelessWidget {
  const _QrDecodePanel({
    required this.controller,
    required this.isDraggingFile,
    required this.isDecoding,
    required this.source,
    required this.imageBytes,
    required this.statusText,
    required this.isError,
    required this.onDragEntered,
    required this.onDragExited,
    required this.onDropFiles,
    required this.onPickImage,
    required this.onPasteImage,
    required this.onCopyResult,
    required this.onCopyUrlEncodedResult,
    required this.onOpenUrl,
    required this.canOpenUrl,
    required this.onClear,
  });

  final TextEditingController controller;
  final bool isDraggingFile;
  final bool isDecoding;
  final String? source;
  final Uint8List? imageBytes;
  final String? statusText;
  final bool isError;
  final VoidCallback onDragEntered;
  final VoidCallback onDragExited;
  final ValueChanged<List<DropItem>> onDropFiles;
  final VoidCallback onPickImage;
  final VoidCallback onPasteImage;
  final VoidCallback onCopyResult;
  final VoidCallback onCopyUrlEncodedResult;
  final VoidCallback onOpenUrl;
  final bool canOpenUrl;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return DropTarget(
      onDragEntered: (_) => onDragEntered(),
      onDragExited: (_) => onDragExited(),
      onDragDone: (DropDoneDetails details) => onDropFiles(details.files),
      child: _QrPanelSurface(
        isHighlighted: isDraggingFile,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: 4, child: _buildImage(context)),
            const SizedBox(width: 20),
            Expanded(flex: 5, child: _buildResult()),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '解析二维码',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: const Color(0xFF23313C),
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          isDecoding ? '正在解析图片...' : '支持粘贴、拖拽或选择二维码图片。',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: const Color(0xFF607180)),
        ),
        const SizedBox(height: 12),
        Expanded(child: _buildImagePreview()),
        if (source != null) ...[
          const SizedBox(height: 8),
          Text(
            '来源：$source',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: const Color(0xFF607180)),
          ),
        ],
        const SizedBox(height: 12),
        _buildImageActions(),
      ],
    );
  }

  Widget _buildImagePreview() {
    final bytes = imageBytes;
    return Center(
      child: bytes == null
          ? const _QrEmptyState(message: '粘贴、拖拽或选择图片后会在这里显示二维码。')
          : Image.memory(
              bytes,
              key: const ValueKey('qr-decode-image'),
              fit: BoxFit.contain,
              errorBuilder: (_, _, _) =>
                  const _QrEmptyState(message: '无法预览此图片，请重新选择。'),
            ),
    );
  }

  Widget _buildImageActions() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        FilledButton.icon(
          onPressed: isDecoding ? null : onPasteImage,
          icon: const Icon(Icons.content_paste_rounded, size: 18),
          label: const Text('粘贴解析'),
        ),
        OutlinedButton.icon(
          onPressed: isDecoding ? null : onPickImage,
          icon: const Icon(Icons.upload_file_rounded, size: 18),
          label: const Text('选择图片'),
        ),
      ],
    );
  }

  Widget _buildResult() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (statusText != null) ...[
          _QrMessageBanner(message: statusText!, isError: isError),
          const SizedBox(height: 12),
        ],
        Expanded(
          child: TextField(
            controller: controller,
            readOnly: true,
            minLines: null,
            maxLines: null,
            expands: true,
            decoration: const InputDecoration(
              labelText: '解析结果',
              hintText: '解析出的二维码内容会显示在这里',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
          ),
        ),
        const SizedBox(height: 12),
        _buildResultActions(),
      ],
    );
  }

  Widget _buildResultActions() {
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: 8,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          onPressed: onCopyResult,
          icon: const Icon(Icons.copy_rounded, size: 18),
          label: const Text('复制结果'),
        ),
        OutlinedButton.icon(
          onPressed: onCopyUrlEncodedResult,
          icon: const Icon(Icons.link_rounded, size: 18),
          label: const Text('复制URL编码'),
        ),
        OutlinedButton.icon(
          onPressed: canOpenUrl ? onOpenUrl : null,
          icon: const Icon(Icons.open_in_browser_rounded, size: 18),
          label: const Text('打开URL'),
        ),
        OutlinedButton.icon(
          onPressed: onClear,
          icon: const Icon(Icons.cleaning_services_rounded, size: 18),
          label: const Text('清空'),
        ),
      ],
    );
  }
}

class _QrPanelSurface extends StatelessWidget {
  const _QrPanelSurface({required this.child, this.isHighlighted = false});

  final Widget child;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFF7FAFB),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isHighlighted
              ? const Color(0xFF0F766E)
              : const Color(0xFFD8E2E8),
          width: isHighlighted ? 1.4 : 1,
        ),
      ),
      child: Padding(padding: const EdgeInsets.all(20), child: child),
    );
  }
}
