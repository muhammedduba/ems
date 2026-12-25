import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SimpleImagesViewer extends StatefulWidget {
  final List<String> imagesSource;
  final Duration duration;
  const SimpleImagesViewer(
      {Key? key, required this.imagesSource, required this.duration})
      : super(key: key);

  @override
  State<SimpleImagesViewer> createState() => _SimpleImagesViewerState();
}

class _SimpleImagesViewerState extends State<SimpleImagesViewer>
    with SingleTickerProviderStateMixin {
  int _pos = 0;
  late Timer _timer;
  late AnimationController _controller;
  _SimpleImagesViewerState();
  @override
  void initState() {
    _timer = Timer.periodic(widget.duration, (timer) {
      setState(() {
        _pos = (_pos + 1) % widget.imagesSource.length;
      });
    });
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _timer.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeOutDown(
        //controller: (controller) => _controller = controller,
        duration: const Duration(milliseconds: 1700),
        child: Image.asset(
          widget.imagesSource[_pos],
          fit: BoxFit.cover,
        ));
  }
}
