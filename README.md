# Old Europe 1300 - Fixes

A small submod for [Dikk Society: Old Europe 1300](https://steamcommunity.com/sharedfiles/filedetails/?id=3332176663) (Hearts of Iron IV 1.20). It targets problems players report most often in the Workshop comments.

**Status: early test version.** Version 0.1 loads and starts a new game without script errors from the changed files. The effect of the changes over a longer game, and multiplayer, are not tested yet.

## Changes

Bug fixes:

- **Lag:** the economy index, economy maintenance, war exhaustion and HRE checks made every country loop over every other country. Each country now handles only itself.
- **Discontent never going down:** it only fell with all four budgets above 80% or the Statute law. One budget above 80% is enough, and it slowly recovers when nothing is causing it. Bankruptcy is no longer counted twice.
- **HRE:** the "at war with the HRE" status no longer switches on and off daily, and the emperor no longer attacks countries whose war with the HRE is over.
- **Peace:** fixed an invalid action type, two divisions by zero, and peace deals that could puppet countries owning no states.
- **Ilkhanate:** focus `HUL_207` could never be completed because it required two mutually exclusive branches.

Balance changes:

- **Maintaining the economy** is halved by default. Set the game rule to *Full* for the original value.
- **Economic pressure** (losing resources to neighbours) can hit a country at most once every 180 days.

Portraits:

- 30 rulers use historical paintings, miniatures, prints and sculptures instead of the generated portraits. Sources and licences are in [PORTRAITS.md](PORTRAITS.md).

Roads and wagons:

- Railways look like roads, trains are horse-drawn wagons, and railway bridges have new 3D models. Icons and English names match. Game mechanics are unchanged.
- The wagons and bridges were made for this submod. The horse is based on the cavalry horse model from the game files.
- New in v0.3 and not confirmed in game yet.

Medieval names and icons (new in v0.4):

- 615 country-specific WW2 equipment names in 27 countries now use the mod's medieval names.
- 110 technology icons that showed tanks and modern weapons now use the mod's own icons.

Trial fix:

- **"Back" on the country list:** the button did nothing until a country was selected. The mod has only one scenario, which may be the cause, so v0.4 adds an identical second one, "Gathering Storm (same start)". Not confirmed to help yet.

## Known limits

- The cause of crashes during peace conferences is not confirmed. The peace fixes remove script errors, but may not stop the crash.
- Based on the mod version of 21 Nov 2026. When the main mod updates, the files here must be updated too, or they will undo its changes.
- In multiplayer everyone needs the same version of this submod.

## Installation

1. Subscribe to the [main mod](https://steamcommunity.com/sharedfiles/filedetails/?id=3332176663).
2. Download the ZIP from [Releases](https://github.com/FalconDevX/old-europe-1300-fixes/releases) (`old-europe-1300-fixes-<version>.zip`, not "Source code").
3. Unpack it into `Documents/Paradox Interactive/Hearts of Iron IV/mod`. That folder should now contain `old-europe-1300-fixes.mod` and the `old-europe-1300-fixes` folder.
4. In the launcher, make a playset with the main mod and this one below it.
5. Start a new game.

For multiplayer, everyone needs the same ZIP, the same game version and the same playset.

To build the ZIP yourself, run `sh build.sh`.

## Credits

Original mod by its authors, continued by Ulfskorn and the Dikk Society community. The first commit holds the unmodified files, so `git diff` against it shows every change.
