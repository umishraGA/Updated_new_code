import 'package:flutter/material.dart';

class AssetImageCache extends StatefulWidget {
  final String assetPath;
  final BoxFit fit;
  final Widget Function(BuildContext, Object, StackTrace?)? errorBuilder;
  final double? width;
  final double? height;

  const AssetImageCache({
    super.key,
    required this.assetPath,
    this.fit = BoxFit.cover,
    this.errorBuilder,
    this.width,
    this.height,
  });

  @override
  State<AssetImageCache> createState() => _AssetImageCacheState();
}

class _AssetImageCacheState extends State<AssetImageCache> {
  late Future<bool> _checkImageExists;

  @override
  void initState() {
    super.initState();
    _checkImageExists = _doesAssetExist(widget.assetPath);
  }

  Future<bool> _doesAssetExist(String assetPath) async {
    try {
      // For checking asset's existence
      final bundle = DefaultAssetBundle.of(context);
      await bundle.load(assetPath);
      print('✅ Asset exists: $assetPath');
      return true;
    } catch (e) {
      print('❌ Asset does not exist: $assetPath - Error: $e');
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _checkImageExists,
      builder: (context, snapshot) {
        // Still loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Container(
            width: widget.width,
            height: widget.height,
            color: Colors.grey[300],
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // Asset exists, show it
        if (snapshot.data == true) {
          return Image.asset(
            widget.assetPath,
            fit: widget.fit,
            width: widget.width,
            height: widget.height,
            errorBuilder: (context, error, stackTrace) {
              print('Failed to load asset: ${widget.assetPath} - $error');
              return widget.errorBuilder != null
                  ? widget.errorBuilder!(context, error, stackTrace)
                  : _buildErrorPlaceholder();
            },
          );
        }

        // Asset doesn't exist
        return widget.errorBuilder != null
            ? widget.errorBuilder!(context, Exception("Asset not found"), null)
            : _buildErrorPlaceholder();
      },
    );
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      width: widget.width,
      height: widget.height,
      color: Colors.grey[300],
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.broken_image, size: 40, color: Colors.grey[600]),
            const SizedBox(height: 8),
            Text(
              'Image not found',
              style: TextStyle(color: Colors.grey[600]),
            ),
            Text(
              widget.assetPath.split('/').last,
              style: TextStyle(color: Colors.grey[500], fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
