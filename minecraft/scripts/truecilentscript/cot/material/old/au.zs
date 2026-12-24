#priority 4999

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;

//
var auroral_crystal_block = VanillaFactory.createBlock("auroral_crystal_block", <blockmaterial:iron>);
auroral_crystal_block.fullBlock = true;
auroral_crystal_block.lightOpacity = 255;
auroral_crystal_block.translucent = false;
auroral_crystal_block.lightValue = 0.0;
auroral_crystal_block.blockHardness = 5.0;
auroral_crystal_block.blockResistance = 5.0;
auroral_crystal_block.toolClass = "pickaxe";
auroral_crystal_block.toolLevel = 3;
auroral_crystal_block.blockSoundType = <soundtype:metal>;
auroral_crystal_block.register();

//
var washed_ore_platinum = VanillaFactory.createBlock("washed_ore_platinum", <blockmaterial:iron>);
washed_ore_platinum.fullBlock = true;
washed_ore_platinum.lightOpacity = 255;
washed_ore_platinum.translucent = false;
washed_ore_platinum.lightValue = 0.0;
washed_ore_platinum.blockHardness = 5.0;
washed_ore_platinum.blockResistance = 5.0;
washed_ore_platinum.toolClass = "pickaxe";
washed_ore_platinum.toolLevel = 3;
washed_ore_platinum.blockSoundType = <soundtype:metal>;
washed_ore_platinum.register();

