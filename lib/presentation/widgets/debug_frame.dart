import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

extension DebugFrameWidget on Widget {
  DebugFrame debugFrame(String label, {Key? key}) {
    return DebugFrame(key: key, label: label, child: this);
  }
}

class DebugFrame extends SingleChildRenderObjectWidget {
  const DebugFrame({super.key, required this.label, required Widget super.child});

  final String label;

  @override
  _RenderDebugFrame createRenderObject(BuildContext context) {
    return _RenderDebugFrame(label: label);
  }

  @override
  void updateRenderObject(BuildContext context, _RenderDebugFrame renderObject) {
    renderObject.label = label;
  }
}

class _RenderDebugFrame extends RenderProxyBox {
  _RenderDebugFrame({required String label}) : _label = label;

  String get label => _label;
  String _label;

  set label(String value) {
    if (_label == value) {
      return;
    }
    _label = value;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    super.performLayout();
    debugPrint("`$label`: $size");
  }
}
