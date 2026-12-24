#priority 7143

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;

var block_0 = VanillaFactory.createBlock("block_0",<blockmaterial:iron>);

block_0.fullBlock = true;

block_0.lightValue = 1;

block_0.blockHardness = 5.0;

block_0.blockResistance = 5.0;

block_0.toolClass = "pickaxe";

block_0.toolLevel = 2;

block_0.blockSoundType = <soundtype:stone>;

block_0.register();