<p align="center">
  <img src="https://raw.githubusercontent.com/qalvinahmad/squircle/main/screenshots/logo.png" alt="squircle_avatar logo" width="96" />
</p>

# squircle_avatar

[![pub package](https://img.shields.io/pub/v/squircle_avatar.svg)](https://pub.dev/packages/squircle_avatar)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Squircle avatar, badge and container widgets for Flutter. The only dependency is Flutter's own `material_ui`.

**[Try it in your browser](https://qalvinahmad.github.io/squircle/)**: change the options and copy the code.

<p align="center">
  <img src="https://raw.githubusercontent.com/qalvinahmad/squircle/main/screenshots/example.png" alt="Example app with avatars, badges and a container" width="360" />
</p>

The package has three widgets:

- `SquircleAvatar` shows an image, initials or any child, with an optional gradient, border, shadow, badge and tap callbacks.
- `SquircleBadge` is the status dot. Give it a child to show a counter.
- `SquircleContainer` is a container that paints and clips to the same shape.

The shape is Flutter's `ContinuousRectangleBorder`.

## Install

```bash
flutter pub add squircle_avatar
```

```dart
import 'package:squircle_avatar/squircle_avatar.dart';
```

Needs Flutter 3.47 or later and an app that uses [`material_ui`](https://pub.dev/packages/material_ui). For older apps, use version 1.0.1.

## Usage

### Initials with a badge

```dart
SquircleAvatar(
  size: 48,
  initials: 'A',
  backgroundColor: const Color(0xFF8B5CF6),
  showBadge: true,
  onTap: () => debugPrint('Avatar tapped'),
)
```

### Image

Any `ImageProvider` works. Initials are not shown while an image is set, including when the image fails to load.

```dart
SquircleAvatar(
  size: 56,
  image: const NetworkImage('https://example.com/avatar.jpg'),
  showBadge: true,
  badgeSize: 14,
)
```

### Gradient and shadow

```dart
SquircleAvatar(
  size: 50,
  initials: 'JD',
  gradient: const LinearGradient(
    colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
  ),
  boxShadow: [
    BoxShadow(
      color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ],
)
```

### Counter badge

```dart
const SquircleAvatar(
  size: 56,
  initials: 'TEAM',
  badge: SquircleBadge(
    size: 22,
    color: Color(0xFFDC2626),
    child: Text('3', style: TextStyle(color: Colors.white, fontSize: 11)),
  ),
  badgeOffset: Offset(6, -6),
)
```

### Border

```dart
const SquircleAvatar(
  size: 72,
  borderRadius: BorderRadius.all(Radius.circular(36)),
  border: BorderSide(color: Color(0xFF8B5CF6), width: 3),
  backgroundColor: Colors.white,
  child: Icon(Icons.person, color: Color(0xFF8B5CF6)),
)
```

Keep `borderRadius` at `size / 2` or less when you use a border. The default radius is `size * 0.7`, where the corner curves overlap and the outline shows small steps.

### Container

```dart
SquircleContainer(
  padding: const EdgeInsets.all(20),
  gradient: const LinearGradient(
    colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)],
  ),
  child: const Text(
    'Squircle card',
    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
)
```

## Properties

### SquircleAvatar

| Property | Type | Default | Description |
|---|---|---|---|
| `size` | `double` | `40.0` | Width and height. |
| `borderRadius` | `BorderRadius?` | `size * 0.7` | Corner radius. |
| `child` | `Widget?` | `null` | Custom content, used before `image` and `initials`. |
| `image` | `ImageProvider?` | `null` | Image, cropped to cover the avatar. |
| `initials` | `String?` | `null` | Text shown in upper case when there is no child or image. |
| `textStyle` | `TextStyle?` | white, bold | Style of the initials. |
| `backgroundColor` | `Color?` | theme `primaryColor` | Fill color. Ignored when `gradient` or `image` is set. |
| `gradient` | `Gradient?` | `null` | Background gradient. |
| `border` | `BorderSide?` | `null` | Outline. |
| `boxShadow` | `List<BoxShadow>?` | `null` | Shadows. |
| `showBadge` | `bool` | `false` | Shows the default badge. |
| `badge` | `Widget?` | `null` | Custom badge, shown even when `showBadge` is false. |
| `badgeColor` | `Color` | `Color(0xFF4CAF50)` | Default badge color. |
| `badgeSize` | `double` | `12.0` | Default badge diameter. |
| `badgeBorderColor` | `Color` | `Colors.white` | Default badge outline color. |
| `badgeBorderWidth` | `double` | `2.0` | Default badge outline width. |
| `badgeAlignment` | `Alignment` | `Alignment.topRight` | Badge position. |
| `badgeOffset` | `Offset` | `Offset.zero` | Moves the badge from that position. |
| `onTap`, `onLongPress` | `VoidCallback?` | `null` | Gesture callbacks. |

`SquircleBadge` and `SquircleContainer` are covered in the [API documentation](https://pub.dev/documentation/squircle_avatar/latest/).

## Example and tests

The example app has a playground: change the options, watch the widget update and
copy the matching code.

[![The playground with a live preview, controls and code](https://raw.githubusercontent.com/qalvinahmad/squircle/main/screenshots/playground.png)](https://qalvinahmad.github.io/squircle/)

```bash
cd example && flutter run -d chrome
flutter test                # from the repository root
```

## Contributing

Report bugs and ideas in [GitHub issues](https://github.com/qalvinahmad/squircle/issues).

## License

MIT, see [LICENSE](LICENSE).
