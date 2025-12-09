import 'package:flutter/material.dart';

class BigCounter extends StatefulWidget {
  final int count;
  const BigCounter({super.key, required this.count});

  @override
  State<BigCounter> createState() => _BigCounterState();
}

class _BigCounterState extends State<BigCounter> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 160));
  }

  @override
  void didUpdateWidget(covariant BigCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.count != widget.count) {
      _ctrl.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween(begin: 1.0, end: 1.08).animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut)),
      child: Container(
        width: 180,
        height: 180,
        decoration: BoxDecoration(color: Theme.of(context).cardColor, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 8)]),
        alignment: Alignment.center,
        child: Text('${widget.count}', style: Theme.of(context).textTheme.headlineLarge),
      ),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }
}
