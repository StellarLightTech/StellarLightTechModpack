#priority 7141

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var core_1 = VanillaFactory.createBlock("core_1",<blockmaterial:iron>);

core_1.fullBlock = true;

core_1.lightValue = 1;

core_1.blockHardness = 5.0;

core_1.blockResistance = 5.0;

core_1.toolClass = "pickaxe";

core_1.toolLevel = 2;

core_1.blockSoundType = <soundtype:stone>;

core_1.register();