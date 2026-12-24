#priority 7142

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var core_2 = VanillaFactory.createBlock("core_2",<blockmaterial:iron>);

core_2.fullBlock = true;

core_2.lightValue = 1;

core_2.blockHardness = 5.0;

core_2.blockResistance = 5.0;

core_2.toolClass = "pickaxe";

core_2.toolLevel = 2;

core_2.blockSoundType = <soundtype:stone>;

core_2.register();