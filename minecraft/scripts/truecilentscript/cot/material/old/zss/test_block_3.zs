#priority 6142

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var test_block_3 = VanillaFactory.createBlock("test_block_3",<blockmaterial:iron>);

test_block_3.fullBlock = true;

test_block_3.lightValue = 1;

test_block_3.blockHardness = 5.0;

test_block_3.blockResistance = 5.0;

test_block_3.toolClass = "pickaxe";

test_block_3.toolLevel = 2;

test_block_3.blockSoundType = <soundtype:stone>;

test_block_3.register();