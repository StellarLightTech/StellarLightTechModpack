#priority 4200

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;
import mods.contenttweaker.Item;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.oredict.IOreDictEntry;


// 罕土氧化物粉
var rare_earth_oxide_dust = VanillaFactory.createItem("rare_earth_oxide_dust");
rare_earth_oxide_dust.maxStackSize = 64;
rare_earth_oxide_dust.creativeTab = <creativetab:misc>;
rare_earth_oxide_dust.register();

// 二氧化铈粉
var cerium_dioxide_dust = VanillaFactory.createItem("cerium_dioxide_dust");
cerium_dioxide_dust.maxStackSize = 64;
cerium_dioxide_dust.creativeTab = <creativetab:misc>;
cerium_dioxide_dust.register();

// 铈锭
var cerium_ingot = VanillaFactory.createItem("cerium_ingot");
cerium_ingot.maxStackSize = 64;
cerium_ingot.creativeTab = <creativetab:misc>;
cerium_ingot.register();

// 钬粉
var holmium_dust = VanillaFactory.createItem("holmium_dust");
holmium_dust.maxStackSize = 64;
holmium_dust.creativeTab = <creativetab:misc>;
holmium_dust.register();

// 钬锭
var holmium_ingot = VanillaFactory.createItem("holmium_ingot");
holmium_ingot.maxStackSize = 64;
holmium_ingot.creativeTab = <creativetab:misc>;
holmium_ingot.register();

// 镧粉
var lanthanum_dust = VanillaFactory.createItem("lanthanum_dust");
lanthanum_dust.maxStackSize = 64;
lanthanum_dust.creativeTab = <creativetab:misc>;
lanthanum_dust.register();

// 镧锭
var lanthanum_ingot = VanillaFactory.createItem("lanthanum_ingot");
lanthanum_ingot.maxStackSize = 64;
lanthanum_ingot.creativeTab = <creativetab:misc>;
lanthanum_ingot.register();

// 钕粉
var neodymium_dust = VanillaFactory.createItem("neodymium_dust");
neodymium_dust.maxStackSize = 64;
neodymium_dust.creativeTab = <creativetab:misc>;
neodymium_dust.register();

// 钕锭
var neodymium_ingot = VanillaFactory.createItem("neodymium_ingot");
neodymium_ingot.maxStackSize = 64;
neodymium_ingot.creativeTab = <creativetab:misc>;
neodymium_ingot.register();

// 钐粉
var samarium_dust = VanillaFactory.createItem("samarium_dust");
samarium_dust.maxStackSize = 64;
samarium_dust.creativeTab = <creativetab:misc>;
samarium_dust.register();

// 钐锭
var samarium_ingot = VanillaFactory.createItem("samarium_ingot");
samarium_ingot.maxStackSize = 64;
samarium_ingot.creativeTab = <creativetab:misc>;
samarium_ingot.register();

// 氟碳镧钾粉
var potassium_flourocarbonate_lanthanum_dust = VanillaFactory.createItem("potassium_flourocarbonate_lanthanum_dust");
potassium_flourocarbonate_lanthanum_dust.maxStackSize = 64;
potassium_flourocarbonate_lanthanum_dust.creativeTab = <creativetab:misc>;
potassium_flourocarbonate_lanthanum_dust.register();

// 
var sodium_fluorosilicate = VanillaFactory.createItem("sodium_fluorosilicate");
sodium_fluorosilicate.maxStackSize = 64;
sodium_fluorosilicate.creativeTab = <creativetab:misc>;
sodium_fluorosilicate.register();

// 
var bio_plastic_plate = VanillaFactory.createItem("bio_plastic_plate");
bio_plastic_plate.maxStackSize = 64;
bio_plastic_plate.creativeTab = <creativetab:misc>;
bio_plastic_plate.register();

// 
var mix_plastic_plate = VanillaFactory.createItem("mix_plastic_plate");
mix_plastic_plate.maxStackSize = 64;
mix_plastic_plate.creativeTab = <creativetab:misc>;
mix_plastic_plate.register();

// 蓝晶碳纳米镧合金
var crystal_blue_carbon_nano_lanthanum_alloy = VanillaFactory.createItem("crystal_blue_carbon_nano_lanthanum_alloy");
crystal_blue_carbon_nano_lanthanum_alloy.maxStackSize = 64; crystal_blue_carbon_nano_lanthanum_alloy.creativeTab = <creativetab:misc>; crystal_blue_carbon_nano_lanthanum_alloy.register();

// 基岩磁轴锭
var bedrock_magnetic_shaft_ingot = VanillaFactory.createItem("bedrock_magnetic_shaft_ingot");
bedrock_magnetic_shaft_ingot.maxStackSize = 64; 
bedrock_magnetic_shaft_ingot.creativeTab = <creativetab:misc>; 
bedrock_magnetic_shaft_ingot.register(); 

//粗浮月胚
val floatium_crude as Item = VanillaFactory.createItem("floatium_crude");
floatium_crude.maxStackSize = 64;
floatium_crude.rarity = "RARE";
floatium_crude.glowing = true;
floatium_crude.register();

//浮月宝石
val floatium_gem as Item = VanillaFactory.createItem("floatium_gem");
floatium_gem.maxStackSize = 64;
floatium_gem.rarity = "RARE";
floatium_gem.glowing = true;
floatium_gem.register();

//暗物质锭
val dark_matter_ingot = VanillaFactory.createItem("dark_matter_ingot");
dark_matter_ingot.maxStackSize = 64;
dark_matter_ingot.rarity = "RARE";
dark_matter_ingot.register();

//红物质锭
val red_matter_ingot = VanillaFactory.createItem("red_matter_ingot");
red_matter_ingot.maxStackSize = 64;
red_matter_ingot.rarity = "RARE";
red_matter_ingot.register();

//远古岩石粉
val ancient_stone_dust = VanillaFactory.createItem("ancient_stone_dust");
ancient_stone_dust.maxStackSize = 64;
ancient_stone_dust.register();

//主序星晶质锭
val main_sequence_star_crystal_ingot = VanillaFactory.createItem("main_sequence_star_crystal_ingot");
main_sequence_star_crystal_ingot.maxStackSize = 64;
main_sequence_star_crystal_ingot.rarity = "rare";
main_sequence_star_crystal_ingot.register();