## What it is

Terra Palus Next adds a swamp moon of Gleba where biters and pentapods live side by side. You mine Palusium ore there to build inhibitor lamps that freeze them in place, UV turrets that drive them off and charging stations for your power armor. By default, Terra Palus stays at midnight, so solar panels only work in orbit.

![Inhibitor lamps freeze an attack](https://i.imgur.com/Nm1hnri.mp4)

The moon has iron, copper, coal, stone, crude oil and water. Patches of natural yumako soil and natural jellynut soil let you grow yumako trees and jellystems away from Gleba.

This is a fork of [Terra Palus](https://mods.factorio.com/mod/terrapalus) by Lukah. I ported it to Factorio 2.1, fixed bugs and added optional uranium ore and stromatolites, compatibility fixes for several enemy and map generation mods, and a way to switch a save from the original.

## Before you install

The research "Moon discovery Terra Palus" opens the moon after "Planet discovery Gleba" and needs space science packs. Space platforms reach it from Gleba. You can add the mod to an existing Space Age save.

Vanilla recipes and technologies stay as they are. You can place the captive biter spawner on Terra Palus as well as where it fit before. The biolab can be built on Terra Palus too, and at the default pressure of the moon that also lets you build it on Gleba.

## How it plays

Pipe water to your drills to mine Palusium ore, then process it into Palusium plates, Palusium crystals and Ultravium. Plates and crystals build inhibitor lamps and UV turrets. Crystals also go into armor charging stations and personal UV equipment. Ultravium makes the batteries for your armor.

![Drills on Palusium ore and the machines that process it](https://raw.githubusercontent.com/GreenTech-Solutions/terrapalus-updated/master/tools/portal/inline/palusium.jpg)

Bring landfill to build your defenses across wetlands and lakes. Inhibitor lamps freeze biters and pentapods in their radius. Nests and worms stay active. The lamps use a lot of power and stay on unless a circuit condition switches them off. Later lamps reach farther, and the damage variant also slows and hurts enemies in its range. UV turrets drive off the biters and pentapods they hit, and later variants reach farther or hit groups. The UV Spotlight temporarily freezes individual biters and pentapods. These buildings work on any planet.

![Inhibitor lamps freeze an attack, and UV turrets drive one off](https://raw.githubusercontent.com/GreenTech-Solutions/terrapalus-updated/master/tools/portal/inline/lamps-and-turrets.jpg)

Ultravium batteries, battery packs and power cells recharge the equipment in your armor when you use them. A powered armor charging station recharges the equipment in nearby players' armor and in vehicle grids. The UV personal shield spends its energy to freeze biters and pentapods around you and to destroy strafer projectiles. While a charged UV defense turret is in your armor, the biters and pentapods you hit flee.

## Settings

All of them are startup settings.

- "Freeze duration" sets how long an inhibitor lamp takes to freeze an enemy. "Inhibitor radius" and "Lamp power multiplier" set its reach and power draw.
- "Freeze daytime?" holds the clock at "Daytime value", which is midnight by default. "Day/night cycle (minutes)" sets the length of the cycle when the clock runs.
- "Surface pressure (hPa)", "Surface gravity", "Solar power" and "Magnetic field" set the moon's surface properties. "Solar power" also applies to platforms in orbit.
- "Surface temperature" and "Temperature variance" change which ground and trees generate.
- The elevation, biome and mud basin settings shape the terrain. The starting area, fertile spot and spawner settings place the pentapod egg rafts, and "Lowland size" and "Fertile soil frequency" change the plants.
- The fog and cloud settings set their opacity and color.
- "Uranium ore on Terra Palus" adds uranium patches. "Stromatolites on Terra Palus" adds iron and copper stromatolites that you can mine for bacteria. Both are off by default. Turned on in a save that already has Terra Palus, they also generate in its already generated areas that hold no player-owned entities. Turned off, the placed patches and stromatolites stay.

## Coming from Terra Palus?

Use Factorio 2.1.18 or later. Back up your save, turn off Terra Palus and turn on this mod. If Factorio offers to sync mods with the save, keep your current mod selection. The two do not load together.

The moon, buildings, items, research and settings carry over. Inhibitor lamps, UV Spotlights and armor charging stations keep working. Enemies held by the original's inhibitor lamps thaw once no powered, enabled lamp covers them.

## Compatibility

**Requires:** Space Age

With [PlanetsLib](https://mods.factorio.com/mod/PlanetsLib) the space map shows Terra Palus orbiting Gleba. [Resource Spawner Overhaul](https://mods.factorio.com/mod/rso-mod) leaves Terra Palus and Palusium ore to the moon's own map generation, and the mod works alongside [Tenebris Prime](https://mods.factorio.com/mod/tenebris-prime). Inhibitor lamps, UV turrets and the personal UV equipment also freeze or drive off the enemy units of [Enemy Race Manager](https://mods.factorio.com/mod/enemyracemanager), and the faction captive spawners of [Rampant, fixed](https://mods.factorio.com/mod/RampantFixed) can be placed on the moon.

## Bugs and feedback

**GitHub:** [Source](https://github.com/GreenTech-Solutions/terrapalus-updated) · [Issues](https://github.com/GreenTech-Solutions/terrapalus-updated/issues)

Bug reports and feedback are also welcome in the Discussion tab.

## Credits

- Lukah, the author of [Terra Palus](https://mods.factorio.com/mod/terrapalus)
- Neuromantix for the Russian translation of the original mod
- S3BA for the Polish translation
- The moon's music is five tracks from [Pixabay](https://pixabay.com/music/), listed in the [README](https://github.com/GreenTech-Solutions/terrapalus-updated#terra-palus-soundtrack)
