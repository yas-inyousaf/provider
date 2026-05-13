import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:statemanagment/providers/themeprovider/theme.dart';

class ColorPicker extends StatelessWidget {
  static const _colors = [
    "Blue",
    "Red",
    "Green",
    "Purple",
  ];

  static const _swatches = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.purple,
  ];

  const ColorPicker({super.key});

  @override
  Widget build(BuildContext context) {
    final current = context.watch<Themeprovider>().accentColor;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_colors.length, (i) {
        final name = _colors[i];
        final color = _swatches[i];
        final isSelected = current == name;

        return GestureDetector(
          onTap: () => context.read<Themeprovider>().setAccentColor(name),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.only(right: 12),
            width: isSelected ? 56 : 48,
            height: isSelected ? 56 : 48,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: isSelected
                  ? Border.all(color: Colors.black, width: 3)
                  : null,
              boxShadow: isSelected
                  ? [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 9,
                  spreadRadius: 2,
                )
              ]
                  : [],
            ),
            child: isSelected
            ?const Icon(
              Icons.check,
              color: Colors.white,
              size: 20)
              :null,
             ),
          ),
        );
      }),
    );
  }
}
