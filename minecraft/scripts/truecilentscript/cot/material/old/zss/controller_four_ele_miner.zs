#priority 8801

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;


//
var ControllerFourEleMiner = VanillaFactory.createBlock("controller_four_ele_miner", <blockmaterial:iron>);
ControllerFourEleMiner.fullBlock = true;
ControllerFourEleMiner.lightOpacity = 255;
ControllerFourEleMiner.translucent = false;
ControllerFourEleMiner.lightValue = 8.0;
ControllerFourEleMiner.blockHardness = 5.0;
ControllerFourEleMiner.blockResistance = 5.0;
ControllerFourEleMiner.toolClass = "pickaxe";
ControllerFourEleMiner.toolLevel = 2;
ControllerFourEleMiner.blockSoundType = <soundtype:metal>;
ControllerFourEleMiner.register();


//
var ControllerFourEleMinerBig = VanillaFactory.createBlock("controller_four_ele_miner_big", <blockmaterial:iron>);
ControllerFourEleMinerBig.fullBlock = true;
ControllerFourEleMinerBig.lightOpacity = 255;
ControllerFourEleMinerBig.translucent = false;
ControllerFourEleMinerBig.lightValue = 8.0;
ControllerFourEleMinerBig.blockHardness = 5.0;
ControllerFourEleMinerBig.blockResistance = 5.0;
ControllerFourEleMinerBig.toolClass = "pickaxe";
ControllerFourEleMinerBig.toolLevel = 2;
ControllerFourEleMinerBig.blockSoundType = <soundtype:metal>;
ControllerFourEleMinerBig.register();