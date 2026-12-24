#priority 7143

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var core_3 = VanillaFactory.createBlock("core_3",<blockmaterial:iron>);

core_3.fullBlock = true;

core_3.lightValue = 1;

core_3.blockHardness = 5.0;

core_3.blockResistance = 5.0;

core_3.toolClass = "pickaxe";

core_3.toolLevel = 2;

core_3.blockSoundType = <soundtype:stone>;

core_3.register();