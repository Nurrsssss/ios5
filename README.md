# RandomizerApp

A small UIKit-based iOS app that shows a random favorite item (flowers in this example).

## Theme
- **Flowers** (Rose, Tulip, Sunflower, Lily, Orchid, Daisy, Peony, Lavender, Marigold, Iris)

## Devices tested
- iPhone SE (2nd gen simulator)
- iPhone 15 Pro Max simulator

## Features
- Shows image + title for each item.
- `Randomize` button picks a new item (won't repeat the same one twice in a row).
- Auto Layout for all iPhone sizes.
- (Bonus) Description text for each item.

## Known limitations
- Uses local assets only — no dynamic downloads.
- If `Assets.xcassets` images are not named exactly as in the code, images won't load.

## How to run
1. Open `RandomizerApp.xcodeproj` in Xcode.
2. Make sure images from `Assets.xcassets` are present.
3. Build & run on simulator or device.
