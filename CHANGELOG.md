## 2.0.0

Works on Flutter 3.50.

* **Breaking:** uses `package:material_ui` instead of `package:flutter/material.dart`, which Flutter 3.47 deprecated. Needs Flutter 3.47 and Dart 3.13 or later.
* To upgrade, [move your app to `material_ui`](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui). In an app that has not moved, avatars do not see your theme: set `backgroundColor` yourself, or stay on 1.0.1.
* Fixed an assertion failure when `SquircleAvatar` got both `backgroundColor` and `gradient`, or `SquircleContainer` got both `color` and `gradient`. The gradient is used.
* `SquircleAvatar` now clips its `child` to the squircle.
* Long initials stay on one line and scale down to fit, also with large system text.
* Example: sizes, borders and custom badges.
* Rewrote the README and added screenshots of the example app.
* Example: a playground with a live preview, controls and code to copy.
  It also runs online, see the README.

## 1.0.1

* Enhanced `README.md` with official pub.dev version, points, likes, platform badges, GitHub star links, and detailed usage examples.
* Added direct links to pub.dev package and issue tracker.

## 1.0.0

* Initial release of `squircle_avatar`.
* Added `SquircleAvatar` with smooth superellipse curvature, initials formatting, image support, and status indicators.
* Added `SquircleBadge` status indicator component.
* Added `SquircleContainer` with squircle border clipping and styling.
* Added full documentation, preview screenshots, tests, and example application.
