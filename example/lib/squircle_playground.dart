import 'package:material_ui/material_ui.dart';
import 'package:squircle_avatar/squircle_avatar.dart';

import 'playground.dart';

const _corners = {
  'topRight': Alignment.topRight,
  'topLeft': Alignment.topLeft,
  'bottomRight': Alignment.bottomRight,
  'bottomLeft': Alignment.bottomLeft,
};

/// Change a [SquircleAvatar] and copy the code for it.
class SquirclePlayground extends StatelessWidget {
  const SquirclePlayground({super.key});

  @override
  Widget build(BuildContext context) {
    return Playground(
      title: 'SquircleAvatar',
      command: 'flutter pub add squircle_avatar material_ui',
      controls: (_) => [
        const SliderControl('size', 'Size', 140, min: 40, max: 200, unit: 'px'),
        const SliderControl('radius', 'Radius', 70,
            min: 0, max: 140, unit: 'px'),
        const TextControl('initials', 'Initials', 'AA'),
        const ColorControl('color', 'Color', 0xFF6366F1),
        const ToggleControl('gradient', 'Gradient', true),
        const ColorControl('color2', 'Gradient end', 0xFFEC4899),
        const SliderControl('border', 'Border', 0, min: 0, max: 12, unit: 'px'),
        const ColorControl('borderColor', 'Border color', 0xFFFFFFFF),
        const SliderControl('shadow', 'Shadow', 0, min: 0, max: 40, unit: 'px'),
        const ToggleControl('badge', 'Badge', true),
        const ColorControl('badgeColor', 'Badge color', 0xFF4CAF50),
        const SliderControl('badgeSize', 'Badge size', 28,
            min: 8, max: 56, unit: 'px'),
        const SliderControl('badgeBorder', 'Badge border', 4,
            min: 0, max: 8, unit: 'px'),
        ChoiceControl(
            'corner', 'Badge corner', 'topRight', _corners.keys.toList()),
      ],
      preview: (context, values, set) => SquircleAvatar(
        size: values.number('size'),
        borderRadius: BorderRadius.circular(values.number('radius')),
        initials: values.text('initials'),
        backgroundColor: values.color('color'),
        gradient: values.flag('gradient')
            ? LinearGradient(
                colors: [values.color('color'), values.color('color2')],
              )
            : null,
        border: values.number('border') > 0
            ? BorderSide(
                color: values.color('borderColor'),
                width: values.number('border'),
              )
            : null,
        boxShadow: values.number('shadow') > 0
            ? [
                BoxShadow(
                  color: values.color('color'),
                  blurRadius: values.number('shadow'),
                ),
              ]
            : null,
        showBadge: values.flag('badge'),
        badgeColor: values.color('badgeColor'),
        badgeSize: values.number('badgeSize'),
        badgeBorderWidth: values.number('badgeBorder'),
        badgeAlignment: _corners[values.text('corner')]!,
      ),
      code: squircleCode,
      app: (code) => """
import 'package:material_ui/material_ui.dart';
import 'package:squircle_avatar/squircle_avatar.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: ${indent(code, 10).trimLeft()},
        ),
      ),
    );
  }
}
""",
    );
  }
}

String squircleCode(Values values) => callCode('SquircleAvatar', [
      values.arg('size', 'size', 40.0),
      'borderRadius: BorderRadius.circular(${values.code('radius')}),',
      values.arg('initials', 'initials', ''),
      if (values.flag('gradient'))
        'gradient: const LinearGradient(\n'
            '  colors: [${values.code('color')}, ${values.code('color2')}],\n'
            '),'
      else
        'backgroundColor: const ${values.code('color')},',
      if (values.number('border') > 0)
        'border: const BorderSide(\n'
            '  color: ${values.code('borderColor')},\n'
            '  width: ${values.code('border')},\n'
            '),',
      if (values.number('shadow') > 0)
        'boxShadow: const [\n'
            '  BoxShadow(\n'
            '    color: ${values.code('color')},\n'
            '    blurRadius: ${values.code('shadow')},\n'
            '  ),\n'
            '],',
      if (values.flag('badge')) ...[
        'showBadge: true,',
        if (values.get<int>('badgeColor') != 0xFF4CAF50)
          'badgeColor: const ${values.code('badgeColor')},',
        values.arg('badgeSize', 'badgeSize', 12.0),
        values.arg('badgeBorderWidth', 'badgeBorder', 2.0),
        if (values.text('corner') != 'topRight')
          'badgeAlignment: Alignment.${values.text('corner')},',
      ],
    ]);
