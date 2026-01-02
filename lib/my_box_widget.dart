import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyBoxWidget extends LeafRenderObjectWidget {

  @override
  RenderObject createRenderObject(BuildContext context) {
    return MyBoxWidgetRenderObject();
  }

  @override
  void updateRenderObject(BuildContext context, covariant RenderObject renderObject) {
    super.updateRenderObject(context, renderObject);
  }
}


class MyBoxWidgetRenderObject extends RenderBox {
  @override
  void performLayout() {
    size = constraints.constrain(Size(200,200));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    Canvas canvas = context.canvas;
    final paint = Paint();
    paint.color = Colors.red;
    canvas.drawCircle(offset, 40, paint);
    super.paint(context, offset);
  }
}