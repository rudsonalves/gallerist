# Changelog

## 2026/12/10 - media/icons-03

This change expands the icon assets, organizes existing PNG filenames by action area, and adds documentation for a proposed game bot.

1. **assets/icons**

   * Renamed existing action icons with `action-`, `colony-`, `market-`, `media-`, and `sales-` prefixes without changing their image content.
   * Added icons for four art types, three meeple types, and three ticket types.

2. **assets/images/icons.svg**

   * Added vector artwork for modern art, sculpture, photography, and painting icons.
   * Removed embedded PNG reference images and updated the SVG’s swatches and editor metadata.

3. **docs**

   * Added `bot.md` to record the bot’s purpose, preferences, tracked state, first-round decisions, and rules still to be defined.
   * Removed three SVG files for group, public, and thumbs-up icons.

### Conclusion

The change set broadens the available icon assets and records the current bot design. It changes assets and documentation only.
## 2026/12/09 - start/icons-02

This change replaces the app’s game artwork with temporary markers, adds a new icon set with an editable SVG source, and removes the Linux, macOS, and Windows runner projects. It also updates localization generation and the affected widget test.

1. **lib/app/widgets and app screens**

   * Added `GameMarker` to render Material icons or numbered text for game elements, with color and semantic label support.
   * Replaced artwork on the about and launch screens with markers.
   * Replaced the forest floor image and overlay with a solid background color.

2. **lib/features/cards and lib/features/setup**

   * Changed supply, gem, dolmen, and medallion references from asset paths to marker identifiers.
   * Updated cards, instructions, badges, and related dialogs to render those identifiers through `GameMarker`.

3. **assets, docs, and pubspec.yaml**

   * Removed the previous action, background, dolmen, gem, medallion, potion, tablet, and selected icon PNGs, along with their Flutter asset declarations.
   * Added PNG icons for assistants, buying, colonies, contracts, discovery, markets, media, offers, promotion, reputation, sales, and selling, plus `assets/images/icons.svg` as an editable source.
   * Added group, public, and thumb-up SVG files under `docs`.

4. **linux, macos, and windows**

   * Removed the desktop runner projects, build configuration, plugin registration, platform resources, and macOS runner test.

5. **l10n.yaml, lib/l10n, and test/sickle_amulet_test.dart**

   * Added a generated-file header that suppresses `deprecated_member_use` warnings in localization output.
   * Updated the amulet widget test to assert gem placement without checking removed image assets, and specified its localization delegates directly.

6. **.gitignore and CHANGELOG.md**

   * Scoped the manuals ignore rule to the repository root and ignored the temporary `/.commit` release file.
   * Added a changelog containing the `start/icons-01` entry.

### Conclusion

The app now displays temporary markers in place of the removed game artwork, while the new icon assets and SVG source are included in the repository. Desktop runner files have been removed, and localization generation and the affected widget test have been updated.
## 2026/12/09 - start/icons-01

This change replaces the app’s existing game artwork with temporary markers and adds a new set of icon assets and an editable SVG source. It also removes the Linux, macOS, and Windows runner projects and updates localization generation and project files.

1. **lib/app/widgets/game_marker.dart and game screens**

   * Added `GameMarker` to render Material icons or numbered text for actions, gems, dolmens, medallions, potions, and tablets.
   * Replaced image assets with markers across the about and launch screens, cards, automa instructions, setup badges, and related dialogs.
   * Replaced the forest floor image and overlay with a solid background color.

2. **lib/features/cards and lib/features/setup**

   * Changed supply, gem, dolmen, and medallion references from asset paths to marker identifiers.
   * Updated action and inventory views to pass those identifiers to `GameMarker`.

3. **assets, docs, and pubspec.yaml**

   * Removed the previous action, background, dolmen, gem, medallion, potion, tablet, and selected icon PNGs, along with their Flutter asset declarations.
   * Added PNG icons for assistants, buying, colonies, contracts, discovery, markets, media, offers, promotion, reputation, sales, and selling, plus `assets/images/icons.svg` as an editable source.
   * Added group, public, and thumb-up SVG files under `docs`.

4. **linux, macos, and windows**

   * Removed the desktop runner projects, build configuration, plugin registration, platform resources, and the macOS runner test.

5. **l10n.yaml, lib/l10n, and test/sickle_amulet_test.dart**

   * Added a generated-file header to suppress `deprecated_member_use` warnings in localization output.
   * Updated the amulet widget test to assert gem placement without checking removed image assets, and specified its localization delegates directly.

6. **.gitignore and CHANGELOG.md**

   * Scoped the manuals ignore rule to the repository root.
   * Added a changelog file with its heading.

### Conclusion

The app now uses temporary markers where the removed game artwork was displayed, while the new icon assets and SVG source are included in the repository. Desktop runner files have been removed, and localization generation and the affected widget test have been updated.
