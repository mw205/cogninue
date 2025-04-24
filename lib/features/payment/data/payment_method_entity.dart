import 'package:flutter/material.dart';

class PaymentMethodEntity {
  final String id;
  final String name;
  final Widget icon;

  PaymentMethodEntity({
    required this.id,
    required this.name,
    required this.icon,
  });

  @override
  String toString() {
    return 'PaymentMethodEntity{id: $id, name: $name, iconUrl: $icon}';
  }
}
