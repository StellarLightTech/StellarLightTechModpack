#priority 7850

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var time_ingot = VanillaFactory.createItem("time_ingot");
time_ingot.maxStackSize = 64;
time_ingot.creativeTab = <creativetab:misc>;
time_ingot.register();

//
var hot_time_ingot = VanillaFactory.createItem("hot_time_ingot");
hot_time_ingot.maxStackSize = 64;
hot_time_ingot.creativeTab = <creativetab:misc>;
hot_time_ingot.register();


//
var time_dust = VanillaFactory.createItem("time_dust");
time_dust.maxStackSize = 64;
time_dust.creativeTab = <creativetab:misc>;
time_dust.register();

//
var time_nugget = VanillaFactory.createItem("time_nugget");
time_nugget.maxStackSize = 64;
time_nugget.creativeTab = <creativetab:misc>;
time_nugget.register();


//
var time_plate = VanillaFactory.createItem("time_plate");
time_plate.maxStackSize = 64;
time_plate.creativeTab = <creativetab:misc>;
time_plate.register();

//
var time_stick = VanillaFactory.createItem("time_stick");
time_stick.maxStackSize = 64;
time_stick.creativeTab = <creativetab:misc>;
time_stick.register();


//
var time_block = VanillaFactory.createBlock("time_block", <blockmaterial:iron>);
time_block.fullBlock = true;
time_block.lightOpacity = 255;
time_block.translucent = false;
time_block.lightValue = 0.0;
time_block.blockHardness = 5.0;
time_block.blockResistance = 5.0;
time_block.toolClass = "pickaxe";
time_block.toolLevel = 4;
time_block.blockSoundType = <soundtype:metal>;
time_block.register();

