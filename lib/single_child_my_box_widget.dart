import 'package:flutter/material.dart';

class SingleChildMyBoxWidget extends SingleChildRenderObjectWidget{
  Color? color;

  SingleChildMyBoxWidget({this.color});

  @override
  RenderObject createRenderObject(BuildContext context) {
    return SingleChildMyBoxRenderObject(color);
  }

  @override
  void updateRenderObject(BuildContext context, covariant SingleChildMyBoxRenderObject renderObject) {
    renderObject.color = color??Colors.red;
  }

}



class SingleChildMyBoxRenderObject extends RenderBox {

  Color? _color;

  SingleChildMyBoxRenderObject(this._color);

  set color (Color c){
    _color = c;
    markNeedsPaint();
  }

  @override
  void performLayout() {
    size = constraints.constrain(Size(100,100));
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final canvas = context.canvas;
    final paint  = Paint()..color = (_color??Colors.red);
    canvas.drawCircle(offset, 20, paint);
    super.paint(context, offset);
  }

}