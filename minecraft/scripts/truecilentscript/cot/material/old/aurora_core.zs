#priority 8802

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Block;


//
var auroraCore = VanillaFactory.createBlock("aurora_core", <blockmaterial:iron>);

auroraCore.fullBlock = true;

auroraCore.lightOpacity = 255;

auroraCore.translucent = false;

auroraCore.lightValue = 15.0;

auroraCore.blockHardness = 5.0;

auroraCore.blockResistance = 5.0;

auroraCore.toolClass = "pickaxe";

auroraCore.toolLevel = 2;

auroraCore.blockSoundType = <soundtype:metal>;

auroraCore.register();


