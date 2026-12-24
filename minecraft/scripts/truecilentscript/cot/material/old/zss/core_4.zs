#priority 7144

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var core_4 = VanillaFactory.createBlock("core_4",<blockmaterial:iron>);

core_4.fullBlock = true;

core_4.lightValue = 1;

core_4.blockHardness = 5.0;

core_4.blockResistance = 5.0;

core_4.toolClass = "pickaxe";

core_4.toolLevel = 2;

core_4.blockSoundType = <soundtype:stone>;

core_4.register();