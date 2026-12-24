#priority 4222

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;

//hh
var xeracore_block = VanillaFactory.createBlock("xeracore_block", <blockmaterial:iron>);
xeracore_block.fullBlock = true;
xeracore_block.lightOpacity = 255;
xeracore_block.translucent = false;
xeracore_block.lightValue = 0.0;
xeracore_block.blockHardness = 5.0;
xeracore_block.blockResistance = 5.0;
xeracore_block.toolClass = "pickaxe";
xeracore_block.toolLevel = 2;
xeracore_block.blockSoundType = <soundtype:metal>;
xeracore_block.register();


