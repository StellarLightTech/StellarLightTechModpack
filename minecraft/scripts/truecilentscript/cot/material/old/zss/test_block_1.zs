#priority 6140

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var test_block_1 = VanillaFactory.createBlock("test_block_1",<blockmaterial:iron>);

test_block_1.fullBlock = true;

test_block_1.lightValue = 1;

test_block_1.blockHardness = 5.0;

test_block_1.blockResistance = 5.0;

test_block_1.toolClass = "pickaxe";

test_block_1.toolLevel = 2;

test_block_1.blockSoundType = <soundtype:stone>;

test_block_1.register();