import 'package:flutter/foundation.dart';

class Dhikr {
  final String id;
  final String name;
  final int target;
  final bool isCustom;

  Dhikr({required this.id, required this.name, required this.target, this.isCustom = false});

  Dhikr copyWith({String? id, String? name, int? target, bool? isCustom}) {
    return Dhikr(
      id: id ?? this.id,
      name: name ?? this.name,
      target: target ?? this.target,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'target': target, 'isCustom': isCustom};

  factory Dhikr.fromJson(Map<String, dynamic> j) => Dhikr(id: j['id'], name: j['name'], target: j['target'], isCustom: j['isCustom'] ?? false);
}
