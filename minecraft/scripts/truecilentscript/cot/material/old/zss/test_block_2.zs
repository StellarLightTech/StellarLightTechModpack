#priority 6141

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var test_block_2 = VanillaFactory.createBlock("test_block_2",<blockmaterial:iron>);

test_block_2.fullBlock = true;

test_block_2.lightValue = 1;

test_block_2.blockHardness = 5.0;

test_block_2.blockResistance = 5.0;

test_block_2.toolClass = "pickaxe";

test_block_2.toolLevel = 2;

test_block_2.blockSoundType = <soundtype:stone>;

test_block_2.register();