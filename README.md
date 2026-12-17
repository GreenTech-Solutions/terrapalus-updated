> Players: the description, downloads and discussion are on the [mod portal page](https://mods.factorio.com/mod/terrapalus-updated).

# Terra Palus Next

Source of the `terrapalus-updated` mod for Factorio 2.1 and Space Age.

## Upstream

A fork of [Terra Palus](https://mods.factorio.com/mod/terrapalus) by Lukah. The original's portal page lists no source repository, so the base is release 0.2.8 from the mod portal as it is, tagged `v0.2.8` (commit `9ee8805`). The first fork commit on top of it is `b275d3c`. The fork ports the mod to Factorio 2.1, lets saves with `terrapalus` switch over (`migrates_from` in `info.json`, `migrated_storage.lua`), fixes bugs, adds the optional uranium ore and stromatolites and works with Resource Spawner Overhaul, Tenebris Prime, Enemy Race Manager and Rampant, fixed.

Prototype and setting names match the original. Do not rename them: saves depend on them. The exceptions are the 21 noise expressions that collided with Tenebris Prime. They are named `terra_palus_*`, and the old `terrapalus_*` names stay as aliases for surfaces of older saves unless another mod defines them (`data.lua`). The original's `gleba_mud_basins` and `gleba_plants_noise` overrode Gleba's own expressions. The fork names them `terrapalus_mud_basins` and `terrapalus_plants_noise`. Other noise expressions keep their `terrapalus_*` names.

## Layout

| Path | What |
| --- | --- |
| `data.lua` | Data stage entry point, the Resource Spawner Overhaul opt-out and the old noise expression names |
| `data-updates.lua` | Orbit around Gleba with PlanetsLib |
| `data-final-fixes.lua` | Widens placement conditions where needed to include Terra Palus. In Space Age at the default pressure this changes the pressure range of the biolab, which then also fits Gleba, and of captive biter spawners. Captive biter spawners, including those of Rampant, fixed, also require the `terrapalus-captive-nest` surface property, set on Terra Palus and on every planet that met the original conditions of at least one of them. The calls for the agricultural tower, yumako tree, jellystem and fish change nothing in vanilla at the default pressure |
| `prototypes/planet/` | The moon, its map generation, the captive nest surface property, fog and clouds |
| `prototypes/` | Palusium, ultravium, lamps, turrets, equipment, recipes, technologies, stickers, ambient music |
| `settings.lua` | Startup settings |
| `control.lua` | Inhibitor lamps, UV turrets and spotlight, charging stations, personal equipment, night vision warning, the original's storage on a switched save, the optional ore and stromatolites in existing saves |
| `migrated_storage.lua` | Copy of `lua/migrated_storage.lua` from factorio-mod-tools. The check fails if it differs |
| `locale/` | English, Russian, Spanish, French, Hindi, Simplified Chinese and Polish |
| `sound/` | Ambient music and interludes |
| `docs/`, `feedback.md`, `todolist.md`, `planetslibdoc.md` | Notes of the original author. They describe Factorio 2.0 and are partly out of date |
| `tools/portal/` | Mod portal page (`description.md`), its gallery (`images/`) and the scripts that publish them |

## Runtime

`control.lua` keeps the lamps, spotlights, charging stations and frozen enemies in `storage`. Lamps and lamp-frozen enemies are processed in batches every tick, spotlight targeting and charging stations in batches at intervals. The UV personal shield freezes enemies and intercepts strafer projectiles at intervals too. Thawing enemies and enemies frozen by the spotlight or the personal shield are checked every tick. Enemy forces come from the Enemy Race Manager remote interface when it can answer, otherwise from force names that start with `enemy`. Buildings placed or removed by other mods through `script_raised_built`, `script_raised_revive` and `script_raised_destroy` are tracked like buildings placed by hand.

The mod has no remote interface of its own.

## Checks and releases

Checks, the load test and releases run through [factorio-mod-tools](https://github.com/GreenTech-Solutions/factorio-mod-tools) (`.github/workflows/release.yml`). Run `factorio-mod-check` locally before a pull request. A pull request with a release-triggering commit needs a `changes/<name>.<type>` fragment or the `no-notes` label (details in the factorio-mod-tools README). The release workflow writes the version and `changelog.txt`, so do not edit them by hand.

## License

[MIT](./LICENSE), as the original.

## Credits

- Lukah, the author of Terra Palus
- Neuromantix for the Russian translation of the original mod
- S3BA for the Polish translation
- Pixabay for the music, listed below

## Terra Palus soundtrack

Ambient music of the moon, from Pixabay:

- https://pixabay.com/music/mystery-mysterious-and-mystic-116127/
- https://pixabay.com/music/mystery-whispers-in-the-rain-255654/
- https://pixabay.com/music/trap-musique-suspence-mysterieux-199399/
- https://pixabay.com/music/crime-scene-mysterious-disappearances-245988/
- https://pixabay.com/music/mystery-mysterious-mystical-depressive-anxious-143163/
