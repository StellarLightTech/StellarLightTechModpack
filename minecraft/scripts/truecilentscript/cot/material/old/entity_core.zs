#priority 8800

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;


//
var EntityCore = VanillaFactory.createBlock("entity_core", <blockmaterial:iron>);

EntityCore.fullBlock = true;

EntityCore.lightOpacity = 255;

EntityCore.translucent = false;

EntityCore.lightValue = 0.0;

EntityCore.blockHardness = 5.0;

EntityCore.blockResistance = 5.0;

EntityCore.toolClass = "pickaxe";

EntityCore.toolLevel = 2;

EntityCore.blockSoundType = <soundtype:metal>;

EntityCore.register();


