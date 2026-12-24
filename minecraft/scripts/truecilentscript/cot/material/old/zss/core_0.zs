#priority 7140

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var core_0 = VanillaFactory.createBlock("core_0",<blockmaterial:iron>);

core_0.fullBlock = true;

core_0.lightValue = 1;

core_0.blockHardness = 5.0;

core_0.blockResistance = 5.0;

core_0.toolClass = "pickaxe";

core_0.toolLevel = 2;

core_0.blockSoundType = <soundtype:stone>;

core_0.register();