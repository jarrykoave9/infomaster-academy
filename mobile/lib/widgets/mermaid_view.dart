import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

/// Affiche un diagramme Mermaid (WebView sur mobile ; code source en repli ailleurs).
class MermaidView extends StatefulWidget {
  const MermaidView({super.key, required this.code});
  final String code;
  @override
  State<MermaidView> createState() => _MermaidViewState();
}

class _MermaidViewState extends State<MermaidView> {
  WebViewController? _controller;

  bool get _supported =>
      !kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

  @override
  void initState() {
    super.initState();
    if (_supported) {
      final escaped = const HtmlEscape().convert(widget.code);
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.transparent)
        ..loadHtmlString('''
<!doctype html><html><head><meta name="viewport" content="width=device-width, initial-scale=1">
<style>body{margin:0;font-family:sans-serif;display:flex;justify-content:center}</style>
<script src="https://cdn.jsdelivr.net/npm/mermaid@10/dist/mermaid.min.js"></script>
</head><body><pre class="mermaid">$escaped</pre>
<script>mermaid.initialize({startOnLoad:true});</script></body></html>''');
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null) {
      return Container(
        padding: const EdgeInsets.all(12),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: SelectableText(widget.code, style: const TextStyle(fontFamily: 'monospace')),
      );
    }
    return SizedBox(height: 260, child: WebViewWidget(controller: _controller!));
  }
}
