#priority 7850

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var stellarium_ingot = VanillaFactory.createItem("stellarium_ingot");
stellarium_ingot.maxStackSize = 64;
stellarium_ingot.creativeTab = <creativetab:misc>;
stellarium_ingot.register();

//
var stellarium_dust = VanillaFactory.createItem("stellarium_dust");
stellarium_dust.maxStackSize = 64;
stellarium_dust.creativeTab = <creativetab:misc>;
stellarium_dust.register();

//
var mix_stellarium_dust = VanillaFactory.createItem("mix_stellarium_dust");
mix_stellarium_dust.maxStackSize = 64;
mix_stellarium_dust.creativeTab = <creativetab:misc>;
mix_stellarium_dust.register();

//
var stellarium_wafer = VanillaFactory.createItem("stellarium_wafer");
stellarium_wafer.maxStackSize = 64;
stellarium_wafer.creativeTab = <creativetab:misc>;
stellarium_wafer.register();


//
var stellarium_block = VanillaFactory.createBlock("stellarium_block", <blockmaterial:iron>);
stellarium_block.fullBlock = true;
stellarium_block.lightOpacity = 255;
stellarium_block.translucent = false;
stellarium_block.lightValue = 0.0;
stellarium_block.blockHardness = 5.0;
stellarium_block.blockResistance = 5.0;
stellarium_block.toolClass = "pickaxe";
stellarium_block.toolLevel = 2;
stellarium_block.blockSoundType = <soundtype:metal>;
stellarium_block.register();

//
var stellarium_collect_plate = VanillaFactory.createBlock("stellarium_collect_plate", <blockmaterial:iron>);
stellarium_collect_plate.fullBlock = true;
stellarium_collect_plate.lightOpacity = 255;
stellarium_collect_plate.translucent = false;
stellarium_collect_plate.lightValue = 0.0;
stellarium_collect_plate.blockHardness = 5.0;
stellarium_collect_plate.blockResistance = 5.0;
stellarium_collect_plate.toolClass = "pickaxe";
stellarium_collect_plate.toolLevel = 2;
stellarium_collect_plate.blockSoundType = <soundtype:metal>;
stellarium_collect_plate.register();