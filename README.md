# Old Europe 1300 - Fixes

A small submod for [Dikk Society: Old Europe 1300](https://steamcommunity.com/sharedfiles/filedetails/?id=3332176663) (Hearts of Iron IV 1.20). It targets problems players report most often in the Workshop comments.

**Status: not yet tested in game.** The changes have only been checked statically (bracket balance, references, commands against the game's documentation).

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

## Known limits

- The cause of crashes during peace conferences is not confirmed. The peace fixes remove script errors, but may not stop the crash.
- Based on the mod version of 21 Nov 2026. When the main mod updates, the files here must be updated too, or they will undo its changes.
- In multiplayer everyone needs the same version of this submod.

## Installation

1. Subscribe to the main mod.
2. Create `Documents/Paradox Interactive/Hearts of Iron IV/mod/old-europe-1300-fixes.mod` with the contents of `descriptor.mod` plus a line with the path to this folder, for example `path="C:/Users/you/old-europe-1300-fixes"`.
3. In the launcher, make a playset with the main mod and this one below it.
4. Start a new game.

## Credits

Original mod by its authors, continued by Ulfskorn and the Dikk Society community. The first commit holds the unmodified files, so `git diff` against it shows every change.
