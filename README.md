# Squircle Avatar

<p align="center">
  <a href="https://pub.dev/packages/squircle_avatar"><img src="https://img.shields.io/pub/v/squircle_avatar.svg?label=pub.dev&logo=dart&style=for-the-badge&color=0175C2" alt="Pub Version" /></a>
  <a href="https://pub.dev/packages/squircle_avatar/score"><img src="https://img.shields.io/pub/points/squircle_avatar?style=for-the-badge&color=2E8B57" alt="Pub Points" /></a>
  <a href="https://pub.dev/packages/squircle_avatar"><img src="https://img.shields.io/pub/likes/squircle_avatar?style=for-the-badge&color=E91E63" alt="Pub Likes" /></a>
  <a href="https://github.com/qalvinahmad/squircle/stargazers"><img src="https://img.shields.io/github/stars/qalvinahmad/squircle?style=for-the-badge&logo=github&color=24292e" alt="GitHub Stars" /></a>
  <a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/License-MIT-purple.svg?style=for-the-badge" alt="MIT License" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platforms-Android%20%7C%20iOS%20%7C%20Web%20%7C%20macOS%20%7C%20Windows%20%7C%20Linux-blue?style=flat-square" alt="Supported Platforms" />
  <img src="https://img.shields.io/badge/Flutter-3.x%20%7C%20Null--Safe%20%7C%20WASM%20Ready-success?style=flat-square" alt="Flutter & WASM Ready" />
</p>

---

<p align="center">
  A modern, highly customizable <b>Squircle Avatar</b> and shape widget for Flutter with built-in status badges, smooth superellipse curves, initials formatting, image support, gradients, and shadow effects.
</p>

<p align="center">
  <img src="https://raw.githubusercontent.com/qalvinahmad/squircle/main/screenshots/preview.png" alt="Squircle Avatar Preview" width="130" />
</p>

<p align="center">
  <a href="https://pub.dev/packages/squircle_avatar"><b>Explore on Pub.dev</b></a> •
  <a href="https://github.com/qalvinahmad/squircle"><b>GitHub Repository</b></a> •
  <a href="https://github.com/qalvinahmad/squircle/issues"><b>Report Issue</b></a> •
  <a href="https://pub.dev/documentation/squircle_avatar/latest/"><b>API Documentation</b></a>
</p>

---

## ✨ Features

- 🟣 **Squircle Shape**: Continuous rectangle / superellipse smooth corner geometry (inspired by iOS & modern design systems).
- 🔤 **Initials Fallback**: Automatic font scaling and formatting for user initials (e.g., "A", "JD").
- 🖼️ **Image Support**: Compatible with `NetworkImage`, `AssetImage`, `MemoryImage`, etc.
- 🟢 **Status Indicator / Badge**: Built-in online, offline, or custom status badge with configurable size, colors, borders, and positions.
- 🎨 **Gradients & Shadows**: Rich styling options including borders, box shadows, and linear gradients.
- 👆 **Interactivity**: Built-in `onTap` and `onLongPress` gesture handlers.
- 📦 **SquircleContainer**: Reusable container widget with squircle clipping and decorations.

---

## 📦 Installation

Add `squircle_avatar` to your `pubspec.yaml` dependencies:

```yaml
dependencies:
  squircle_avatar: ^1.0.1
```

Or run:

```bash
flutter pub add squircle_avatar
```

Import it in your Dart code:

```dart
import 'package:squircle_avatar/squircle_avatar.dart';
```

---

## 🚀 Usage Examples

### 1. Basic Squircle Avatar with Initials & Online Badge

```dart
SquircleAvatar(
  size: 48,
  initials: 'A',
  backgroundColor: const Color(0xFF8B5CF6),
  showBadge: true,
  badgeColor: const Color(0xFF4CAF50),
  onTap: () {
    print('Avatar tapped!');
  },
)
```

### 2. Squircle Avatar with Image

```dart
SquircleAvatar(
  size: 56,
  image: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150'),
  showBadge: true,
  badgeColor: Colors.green,
  badgeBorderColor: Colors.white,
  badgeSize: 14,
)
```

### 3. Gradient Avatar with Box Shadow

```dart
SquircleAvatar(
  size: 50,
  initials: 'JD',
  gradient: const LinearGradient(
    colors: [Color(0xFF8B5CF6), Color(0xFFEC4899)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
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

### 4. Squircle Container Card

```dart
SquircleContainer(
  padding: const EdgeInsets.all(20),
  gradient: const LinearGradient(
    colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  ),
  boxShadow: [
    BoxShadow(
      color: const Color(0xFF8B5CF6).withValues(alpha: 0.3),
      blurRadius: 16,
      offset: const Offset(0, 8),
    ),
  ],
  child: const Text(
    'Premium Squircle Card',
    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
)
```

---

## ⚙️ Properties Reference

### `SquircleAvatar`

| Property | Type | Default | Description |
|---|---|---|---|
| `size` | `double` | `40.0` | Width and height of the avatar. |
| `borderRadius` | `BorderRadius?` | `BorderRadius.circular(size * 0.7)` | Squircle corner curve radius. |
| `image` | `ImageProvider?` | `null` | Avatar image to display. |
| `initials` | `String?` | `null` | Fallback text/initials if no image is given. |
| `textStyle` | `TextStyle?` | `null` | Style for the initials text. |
| `backgroundColor` | `Color?` | `Theme primaryColor` | Background fill color. |
| `gradient` | `Gradient?` | `null` | Background gradient. |
| `border` | `BorderSide?` | `null` | Border around the avatar. |
| `boxShadow` | `List<BoxShadow>?` | `null` | Shadows cast by the avatar. |
| `showBadge` | `bool` | `false` | Whether to display the status badge. |
| `badgeColor` | `Color` | `Color(0xFF4CAF50)` | Badge indicator background color. |
| `badgeSize` | `double` | `12.0` | Diameter of the badge indicator. |
| `badgeBorderColor`| `Color` | `Colors.white` | Border color around the badge. |
| `badgeBorderWidth`| `double` | `2.0` | Border width around the badge. |
| `badgeAlignment` | `Alignment` | `Alignment.topRight` | Position of the badge. |
| `badgeOffset` | `Offset` | `Offset.zero` | Fine-tune offset for badge location. |
| `onTap` | `VoidCallback?` | `null` | Tap event callback. |
| `onLongPress` | `VoidCallback?` | `null` | Long press event callback. |

---

## 💖 Support & Contribute

If you like this package, please consider giving it a 👍 **[Like on pub.dev](https://pub.dev/packages/squircle_avatar)** and a ⭐ **[Star on GitHub](https://github.com/qalvinahmad/squircle)**!

Contributions, bug reports, and feature requests are welcome at [GitHub Issues](https://github.com/qalvinahmad/squircle/issues).

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
