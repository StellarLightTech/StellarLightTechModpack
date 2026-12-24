#priority 5222

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;

//hh
var star_block = VanillaFactory.createBlock("star_block", <blockmaterial:iron>);
star_block.fullBlock = true;
star_block.lightOpacity = 255;
star_block.translucent = false;
star_block.lightValue = 0.0;
star_block.blockHardness = 5.0;
star_block.blockResistance = 5.0;
star_block.toolClass = "pickaxe";
star_block.toolLevel = 2;
star_block.blockSoundType = <soundtype:metal>;
star_block.register();


//dd
var dreamrockplus = VanillaFactory.createBlock("dreamrockplus", <blockmaterial:iron>);
dreamrockplus.fullBlock = true;
dreamrockplus.lightOpacity = 255;
dreamrockplus.translucent = false;
dreamrockplus.lightValue = 0.0;
dreamrockplus.blockHardness = 5.0;
dreamrockplus.blockResistance = 5.0;
dreamrockplus.toolClass = "pickaxe";
dreamrockplus.toolLevel = 1;
dreamrockplus.blockSoundType = <soundtype:metal>;
dreamrockplus.register();
