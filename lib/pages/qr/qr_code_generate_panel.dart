part of 'qr_code_tool_page.dart';

class _QrGeneratePanel extends StatelessWidget {
  const _QrGeneratePanel({
    required this.controller,
    required this.qrContent,
    required this.canGenerate,
    required this.urlEncodeContent,
    required this.errorCorrectionLevel,
    required this.eyeShape,
    required this.dataModuleShape,
    required this.qrImageSize,
    required this.foregroundColor,
    required this.backgroundColor,
    required this.logoInfo,
    required this.logoScale,
    required this.statusText,
    required this.isError,
    required this.onInputChanged,
    required this.onUrlEncodeChanged,
    required this.onErrorCorrectionLevelChanged,
    required this.onEyeShapeChanged,
    required this.onDataModuleShapeChanged,
    required this.onQrImageSizeChanged,
    required this.onLogoScaleChanged,
    required this.onForegroundColorChanged,
    required this.onBackgroundColorChanged,
    required this.onPickLogoImage,
    required this.onClearLogoImage,
    required this.onCopyContent,
    required this.onSaveImage,
    required this.onClear,
  });

  final TextEditingController controller;
  final String qrContent;
  final bool canGenerate;
  final bool urlEncodeContent;
  final int errorCorrectionLevel;
  final QrEyeShape eyeShape;
  final QrDataModuleShape dataModuleShape;
  final int qrImageSize;
  final Color foregroundColor;
  final Color backgroundColor;
  final QrCodeLogoInfo? logoInfo;
  final double logoScale;
  final String? statusText;
  final bool isError;
  final ValueChanged<String> onInputChanged;
  final ValueChanged<bool> onUrlEncodeChanged;
  final ValueChanged<int> onErrorCorrectionLevelChanged;
  final ValueChanged<QrEyeShape> onEyeShapeChanged;
  final ValueChanged<QrDataModuleShape> onDataModuleShapeChanged;
  final ValueChanged<double> onQrImageSizeChanged;
  final ValueChanged<double> onLogoScaleChanged;
  final ValueChanged<Color> onForegroundColorChanged;
  final ValueChanged<Color> onBackgroundColorChanged;
  final VoidCallback onPickLogoImage;
  final VoidCallback onClearLogoImage;
  final VoidCallback onCopyContent;
  final VoidCallback onSaveImage;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return _QrPanelSurface(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(flex: 5, child: _buildConfiguration(context)),
          const SizedBox(width: 20),
          Expanded(flex: 4, child: _buildPreview()),
        ],
      ),
    );
  }

  Widget _buildConfiguration(BuildContext context) {
    return ListView(
      key: const ValueKey('qr-generate-configuration'),
      padding: const EdgeInsets.only(right: 16),
      children: [
        Text(
          '生成二维码',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: const Color(0xFF23313C),
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          controller: controller,
          minLines: 4,
          maxLines: 5,
          onChanged: onInputChanged,
          decoration: const InputDecoration(
            labelText: '字符串',
            hintText: 'https://example.com/path?name=MyTools',
            border: OutlineInputBorder(),
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 10),
        SwitchListTile(
          value: urlEncodeContent,
          onChanged: onUrlEncodeChanged,
          contentPadding: EdgeInsets.zero,
          title: const Text('生成前先 URL 编码'),
        ),
        _QrGenerateOptions(
          errorCorrectionLevel: errorCorrectionLevel,
          eyeShape: eyeShape,
          dataModuleShape: dataModuleShape,
          qrImageSize: qrImageSize,
          foregroundColor: foregroundColor,
          backgroundColor: backgroundColor,
          logoInfo: logoInfo,
          logoScale: logoScale,
          onErrorCorrectionLevelChanged: onErrorCorrectionLevelChanged,
          onEyeShapeChanged: onEyeShapeChanged,
          onDataModuleShapeChanged: onDataModuleShapeChanged,
          onQrImageSizeChanged: onQrImageSizeChanged,
          onLogoScaleChanged: onLogoScaleChanged,
          onForegroundColorChanged: onForegroundColorChanged,
          onBackgroundColorChanged: onBackgroundColorChanged,
          onPickLogoImage: onPickLogoImage,
          onClearLogoImage: onClearLogoImage,
        ),
      ],
    );
  }

  Widget _buildPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (statusText != null) ...[
          _QrMessageBanner(message: statusText!, isError: isError),
          const SizedBox(height: 12),
        ],
        Expanded(
          child: Center(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: canGenerate
                  ? DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFD8E2E8)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: _QrPreview(
                          qrContent: qrContent,
                          errorCorrectionLevel: errorCorrectionLevel,
                          eyeShape: eyeShape,
                          dataModuleShape: dataModuleShape,
                          foregroundColor: foregroundColor,
                          backgroundColor: backgroundColor,
                          logoInfo: logoInfo,
                          logoScale: logoScale,
                        ),
                      ),
                    )
                  : const _QrEmptyState(message: '输入字符串后会在这里生成二维码。'),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 8,
          runSpacing: 8,
          children: [
            FilledButton.icon(
              onPressed: onCopyContent,
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: const Text('复制内容'),
            ),
            OutlinedButton.icon(
              onPressed: onSaveImage,
              icon: const Icon(Icons.download_rounded, size: 18),
              label: const Text('保存PNG'),
            ),
            OutlinedButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.cleaning_services_rounded, size: 18),
              label: const Text('清空'),
            ),
          ],
        ),
      ],
    );
  }
}
