#priority 4206

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;

//cc
var circuit_workshop_block = VanillaFactory.createBlock("circuit_workshop_block", <blockmaterial:iron>);
circuit_workshop_block.fullBlock = true;
circuit_workshop_block.lightOpacity = 255;
circuit_workshop_block.translucent = false;
circuit_workshop_block.lightValue = 0.0;
circuit_workshop_block.blockHardness = 5.0;
circuit_workshop_block.blockResistance = 5.0;
circuit_workshop_block.toolClass = "pickaxe";
circuit_workshop_block.toolLevel = 2;
circuit_workshop_block.blockSoundType = <soundtype:metal>;
circuit_workshop_block.register();

//dd
var circuit_workshop_core = VanillaFactory.createBlock("circuit_workshop_core", <blockmaterial:iron>);
circuit_workshop_core.fullBlock = true;
circuit_workshop_core.lightOpacity = 255;
circuit_workshop_core.translucent = false;
circuit_workshop_core.lightValue = 0.0;
circuit_workshop_core.blockHardness = 5.0;
circuit_workshop_core.blockResistance = 5.0;
circuit_workshop_core.toolClass = "pickaxe";
circuit_workshop_core.toolLevel = 2;
circuit_workshop_core.blockSoundType = <soundtype:metal>;
circuit_workshop_core.register();

//ee
var neutron_compressor_casing = VanillaFactory.createBlock("neutron_compressor_casing", <blockmaterial:iron>);
neutron_compressor_casing.fullBlock = true;
neutron_compressor_casing.lightOpacity = 255;
neutron_compressor_casing.translucent = false;
neutron_compressor_casing.lightValue = 0.0;
neutron_compressor_casing.blockHardness = 850; 
neutron_compressor_casing.blockResistance = 10.0; 
neutron_compressor_casing.toolClass = "pickaxe";
neutron_compressor_casing.toolLevel = 2; 
neutron_compressor_casing.blockSoundType = <soundtype:metal>;
neutron_compressor_casing.register();

//ff
var super_oil_casing = VanillaFactory.createBlock("super_oil_casing", <blockmaterial:iron>);
super_oil_casing.fullBlock = true;
super_oil_casing.lightOpacity = 255;
super_oil_casing.translucent = false;
super_oil_casing.lightValue = 0.0;
super_oil_casing.blockHardness = 850; 
super_oil_casing.blockResistance = 10.0; 
super_oil_casing.toolClass = "pickaxe";
super_oil_casing.toolLevel = 2; 
super_oil_casing.blockSoundType = <soundtype:metal>;
super_oil_casing.register();

//gg
var rainbow_metal_super_block = VanillaFactory.createBlock("rainbow_metal_super_block", <blockmaterial:iron>);
rainbow_metal_super_block.fullBlock = true;
rainbow_metal_super_block.lightOpacity = 255;
rainbow_metal_super_block.translucent = false;
rainbow_metal_super_block.lightValue = 0.0;
rainbow_metal_super_block.blockHardness = 5.0;
rainbow_metal_super_block.blockResistance = 5.0;
rainbow_metal_super_block.toolClass = "pickaxe";
rainbow_metal_super_block.toolLevel = 4;
rainbow_metal_super_block.blockSoundType = <soundtype:metal>;
rainbow_metal_super_block.register();

//hh
var trantower_core = VanillaFactory.createBlock("trantower_core", <blockmaterial:iron>);
trantower_core.fullBlock = true;
trantower_core.lightOpacity = 255;
trantower_core.translucent = false;
trantower_core.lightValue = 0.0;
trantower_core.blockHardness = 5.0;
trantower_core.blockResistance = 5.0;
trantower_core.toolClass = "pickaxe";
trantower_core.toolLevel = 4;
trantower_core.blockSoundType = <soundtype:metal>;
trantower_core.register();
