import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'icon_with_container_model.dart';
export 'icon_with_container_model.dart';

class IconWithContainerWidget extends StatefulWidget {
  const IconWithContainerWidget({
    super.key,
    required this.icon,
  });

  final Widget? icon;

  @override
  State<IconWithContainerWidget> createState() =>
      _IconWithContainerWidgetState();
}

class _IconWithContainerWidgetState extends State<IconWithContainerWidget> {
  late IconWithContainerModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IconWithContainerModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45.0,
      height: 45.0,
      decoration: BoxDecoration(
        color: Color(0x263D8AF5),
        shape: BoxShape.circle,
      ),
      child: Align(
        alignment: AlignmentDirectional(0.0, 0.0),
        child: widget.icon!,
      ),
    );
  }
}
