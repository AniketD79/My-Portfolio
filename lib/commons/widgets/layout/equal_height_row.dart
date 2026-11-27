import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// A row of equal-width children that are all stretched to the height of the
/// tallest one.
///
/// Unlike `IntrinsicHeight`, this measures children with a real layout pass
/// (pass 1: natural height, pass 2: min height = tallest). Intrinsic text
/// measurement on Flutter Web can be shorter than the real layout, which
/// clipped card content — this avoids that entirely.
///
/// Children must tolerate an unbounded max height in pass 1, so they should
/// not use `Expanded`/`Spacer` vertically.
class EqualHeightRow extends MultiChildRenderObjectWidget {
  const EqualHeightRow({
    super.key,
    required super.children,
    required this.columns,
    this.spacing = 0,
    this.flex,
  });

  /// Number of slots; fewer children leave trailing slots empty.
  final int columns;
  final double spacing;

  /// Optional relative widths per slot (like `Expanded.flex`).
  /// Null means equal widths.
  final List<int>? flex;

  @override
  RenderObject createRenderObject(BuildContext context) {
    assert(
      flex == null || flex!.length == columns,
      'flex needs one entry per column',
    );
    return RenderEqualHeightRow(columns, spacing, flex);
  }

  @override
  void updateRenderObject(
    BuildContext context,
    RenderEqualHeightRow renderObject,
  ) {
    renderObject
      ..columns = columns
      ..spacing = spacing
      ..flex = flex;
  }
}

class _EqualHeightParentData extends ContainerBoxParentData<RenderBox> {}

/// Render object behind [EqualHeightRow].
class RenderEqualHeightRow extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _EqualHeightParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _EqualHeightParentData> {
  RenderEqualHeightRow(this._columns, this._spacing, this._flex);

  int _columns;
  set columns(int value) {
    if (value == _columns) return;
    _columns = value;
    markNeedsLayout();
  }

  double _spacing;
  set spacing(double value) {
    if (value == _spacing) return;
    _spacing = value;
    markNeedsLayout();
  }

  List<int>? _flex;
  set flex(List<int>? value) {
    if (listEquals(value, _flex)) return;
    _flex = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _EqualHeightParentData) {
      child.parentData = _EqualHeightParentData();
    }
  }

  /// Width of slot [index].
  double _slotWidth(double maxWidth, int index) {
    final available = math.max(0.0, maxWidth - _spacing * (_columns - 1));
    final flex = _flex;
    if (flex == null) return available / _columns;
    final total = flex.fold<int>(0, (a, b) => a + b);
    return total == 0 ? 0 : available * flex[index] / total;
  }

  @override
  void performLayout() {
    final maxWidth = constraints.maxWidth;

    // Pass 1: natural heights.
    var tallest = 0.0;
    var index = 0;
    var child = firstChild;
    while (child != null) {
      final itemWidth = _slotWidth(maxWidth, index++);
      child.layout(
        BoxConstraints(minWidth: itemWidth, maxWidth: itemWidth),
        parentUsesSize: true,
      );
      tallest = math.max(tallest, child.size.height);
      child = childAfter(child);
    }

    // Pass 2: stretch everyone to the tallest, then position.
    // Deliberately NOT tight: tight constraints would make each child a
    // relayout boundary, so when web fonts finish loading a card would grow
    // inside its old fixed height without this row re-measuring (clipping).
    // A min height keeps the size equal while letting changes propagate up.
    var x = 0.0;
    index = 0;
    child = firstChild;
    while (child != null) {
      final itemWidth = _slotWidth(maxWidth, index++);
      child.layout(
        BoxConstraints(
          minWidth: itemWidth,
          maxWidth: itemWidth,
          minHeight: tallest,
        ),
        parentUsesSize: true,
      );
      (child.parentData! as _EqualHeightParentData).offset = Offset(x, 0);
      x += itemWidth + _spacing;
      child = childAfter(child);
    }

    size = constraints.constrain(Size(constraints.maxWidth, tallest));
  }

  @override
  void paint(PaintingContext context, Offset offset) =>
      defaultPaint(context, offset);

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) =>
      defaultHitTestChildren(result, position: position);
}
