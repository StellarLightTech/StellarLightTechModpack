#priority 7143

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var block_1 = VanillaFactory.createBlock("block_1",<blockmaterial:iron>);

block_1.fullBlock = true;

block_1.lightValue = 1;

block_1.blockHardness = 5.0;

block_1.blockResistance = 5.0;

block_1.toolClass = "pickaxe";

block_1.toolLevel = 2;

block_1.blockSoundType = <soundtype:stone>;

block_1.register();