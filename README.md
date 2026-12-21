# dybas-voidcraft-extension

An extension mod for Voidcraft that adds recipes for items introduced by other mods and planet mod content.

## What it does

- Expands Voidcraft with additional recipes for compatible modded items.
- Adds Voidcraft support for materials, products, and resources associated with planets/mods.
- Keeps modded and planet-specific content usable in Voidcraft progression.

## Compatibility

This mod is intended to be used alongside Voidcraft and the related mods or planet packs whose items are supported. Availability of recipes depends on the mods enabled in your game.

## Supported Mods

You can check which mods are supported by looking at the list of optional dependencies.

## Disclaimer

This mod can trivialize the challenges of other mods and planets as soon as you unlock their Voidcrafting recipes.

## Versioning

This repository follows [Semantic Versioning 2.0.0](https://semver.org/).

To prevent commits with mismatched versions, enable the repository's pre-commit hook once after cloning:

```sh
git config core.hooksPath .githooks
```

The hook checks the first `Version:` entry in the staged `changelog.txt` (the newest entry) and, when needed, updates `info.json` to match it and stages the change. Any existing working-tree edits in `info.json` are also staged.

## Adding Support for More Mods

There are several ways to request or add support for more mods:

- **Contact me:** Let me know which mod should be added.
- **Modify the zip file:** Add support directly to a downloaded copy of the mod.
- **Fork the repository:** Create your own fork and add support there.

For options to modify the zip file or fork the repository, create a new `.lua` file for the mod. The file should:

1. Check whether the target mod is present and return immediately if it is not, with an assertion.
2. Add the mod's supported recipes in the style used by the existing recipe files.
 
Then add your new `.lua` file to the `modules.lua` list.
No coding knowledge needed, but knowwledge of mod's internal ids is required.
