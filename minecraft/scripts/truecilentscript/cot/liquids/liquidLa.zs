#priority 4820

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Fluid;

import mods.contenttweaker.Color;


// 注册氟碳镧钾矿石浆
var potassium_flourocarbonate_lanthanum_ore_slurry = VanillaFactory.createFluid("potassium_flourocarbonate_lanthanum_ore_slurry", Color.fromHex("7A5C38"));
potassium_flourocarbonate_lanthanum_ore_slurry.fillSound = <soundevent:block.anvil.place>;
potassium_flourocarbonate_lanthanum_ore_slurry.register();

// 注册氟碳镧铈稀土浊溶液
var lanthanum_cerium_flourocarbonate_rare_earth_turbid_solution = VanillaFactory.createFluid("lanthanum_cerium_flourocarbonate_rare_earth_turbid_solution", Color.fromHex("8B7355"));
lanthanum_cerium_flourocarbonate_rare_earth_turbid_solution.fillSound = <soundevent:block.anvil.place>;
lanthanum_cerium_flourocarbonate_rare_earth_turbid_solution.register();

// 注册蒸汽裂化氟碳镧铈泥浆（注：你重复列出，仅注册一次）
var steam_cracked_lanthanum_cerium_flourocarbonate_slurry = VanillaFactory.createFluid("steam_cracked_lanthanum_cerium_flourocarbonate_slurry", Color.fromHex("9D8260"));
steam_cracked_lanthanum_cerium_flourocarbonate_slurry.fillSound = <soundevent:block.anvil.place>;
steam_cracked_lanthanum_cerium_flourocarbonate_slurry.register();

// 注册氟硅酸钠
var sodium_fluorosilicate = VanillaFactory.createFluid("sodium_fluorosilicate", Color.fromHex("607D8B"));
sodium_fluorosilicate.fillSound = <soundevent:block.anvil.place>;
sodium_fluorosilicate.register();

// 注册调制氟碳镧铈泥浆
var prepared_lanthanum_cerium_flourocarbonate_slurry = VanillaFactory.createFluid("prepared_lanthanum_cerium_flourocarbonate_slurry", Color.fromHex("8D6E63"));
prepared_lanthanum_cerium_flourocarbonate_slurry.fillSound = <soundevent:block.anvil.place>;
prepared_lanthanum_cerium_flourocarbonate_slurry.register();

// 注册罕土氧化物浆
var rare_earth_oxide_slurry = VanillaFactory.createFluid("rare_earth_oxide_slurry", Color.fromHex("795548"));
rare_earth_oxide_slurry.fillSound = <soundevent:block.anvil.place>;
rare_earth_oxide_slurry.register();

// 注册镧钕浆
var lanthanum_neodymium_slurry = VanillaFactory.createFluid("lanthanum_neodymium_slurry", Color.fromHex("5D4037"));
lanthanum_neodymium_slurry.fillSound = <soundevent:block.anvil.place>;
lanthanum_neodymium_slurry.register();

// 注册钐钬浆
var samarium_holmium_slurry = VanillaFactory.createFluid("samarium_holmium_slurry", Color.fromHex("6D4C41"));
samarium_holmium_slurry.fillSound = <soundevent:block.anvil.place>;
samarium_holmium_slurry.register();

// 新增：丙酮（液体，颜色为浅无色系E0E0E0）
var acetone = VanillaFactory.createFluid("acetone", Color.fromHex("E0E0E0"));
acetone.fillSound = <soundevent:block.anvil.place>;
acetone.register();

// 镧浆（单独注册）
var lanthanum_slurry = VanillaFactory.createFluid("lanthanum_slurry", Color.fromHex("8C7853"));
lanthanum_slurry.fillSound = <soundevent:block.anvil.place>;
lanthanum_slurry.register();

// 钕浆（单独注册）
var neodymium_slurry = VanillaFactory.createFluid("neodymium_slurry", Color.fromHex("7B68EE"));
neodymium_slurry.fillSound = <soundevent:block.anvil.place>;
neodymium_slurry.register();

// 钐浆（单独注册）
var samarium_slurry = VanillaFactory.createFluid("samarium_slurry", Color.fromHex("8FBC8F"));
samarium_slurry.fillSound = <soundevent:block.anvil.place>;
samarium_slurry.register();

// 钬浆（单独注册）
var holmium_slurry = VanillaFactory.createFluid("holmium_slurry", Color.fromHex("CD5C5C"));
holmium_slurry.fillSound = <soundevent:block.anvil.place>;
holmium_slurry.register();

// 注册丙烯流
var propylene = VanillaFactory.createFluid("propylene", Color.fromHex("E0E0E0"));
propylene.fillSound = <soundevent:block.anvil.place>;  
propylene.register();

// 0. 谷氨酸
var glutamic_acid = VanillaFactory.createFluid("glutamic_acid", Color.fromHex("FFE4E1"));
glutamic_acid.fillSound = <soundevent:block.anvil.place>; 
glutamic_acid.register();

// 1. 甘氨酸
var glycine_acid = VanillaFactory.createFluid("glycine_acid", Color.fromHex("DDD4FF"));
glycine_acid.fillSound = <soundevent:block.anvil.place>; 
glycine_acid.register();

// 2. 淀粉酶（工业酶制剂液）
var amylase_liquids = VanillaFactory.createFluid("amylase_liquids", Color.fromHex("FFFFE0"));
amylase_liquids.fillSound = <soundevent:block.anvil.place>;
amylase_liquids.register();

// 3. 蛋白酶（工业酶制剂液）
var protease_liquids = VanillaFactory.createFluid("protease_liquids", Color.fromHex("D2B48C"));
protease_liquids.fillSound = <soundevent:block.anvil.place>;
protease_liquids.register();

// 4. 纤维素酶（工业酶制剂液）
var cellulase_liquids = VanillaFactory.createFluid("cellulase_liquids", Color.fromHex("98FB98"));
cellulase_liquids.fillSound = <soundevent:block.anvil.place>;
cellulase_liquids.register();

// 5. 聚羟基脂肪酸酯（PHA熔体）
var pha_liquids = VanillaFactory.createFluid("pha_liquids", Color.fromHex("F5F5F5"));
pha_liquids.fillSound = <soundevent:block.anvil.place>;
pha_liquids.register();

// 6. 纤维素
var cellulose_liquids = VanillaFactory.createFluid("cellulose_liquids", Color.fromHex("DCDCDC"));
cellulose_liquids.fillSound = <soundevent:block.anvil.place>;
cellulose_liquids.register();

// 
var ammonium_chloride = VanillaFactory.createFluid("ammonium_chloride", Color.fromHex("F0E68C"));
ammonium_chloride.fillSound = <soundevent:block.anvil.place>;
ammonium_chloride.register();

// 
var oxalic_acid = VanillaFactory.createFluid("oxalic_acid", Color.fromHex("FFD700"));
oxalic_acid.fillSound = <soundevent:block.anvil.place>;
oxalic_acid.register();

// 
var cerium_oxalate = VanillaFactory.createFluid("cerium_oxalate", Color.fromHex("9370DB"));
cerium_oxalate.fillSound = <soundevent:block.anvil.place>;
cerium_oxalate.register();

//
var cerium_chloride = VanillaFactory.createFluid("cerium_chloride", Color.fromHex("32CD32"));
cerium_chloride.fillSound = <soundevent:block.anvil.place>;
cerium_chloride.register();

// 
var cerium_slurry = VanillaFactory.createFluid("cerium_slurry", Color.fromHex("8B4513"));
cerium_slurry.fillSound = <soundevent:block.anvil.place>;
cerium_slurry.register();

// 
var sodium_formate = VanillaFactory.createFluid("sodium_formate", Color.fromHex("888888"));
sodium_formate.fillSound = <soundevent:block.anvil.place>;
sodium_formate.register();

// 
var sodium_oxalate = VanillaFactory.createFluid("sodium_oxalate", Color.fromHex("F5F5DC"));
sodium_oxalate.fillSound = <soundevent:block.anvil.place>;
sodium_oxalate.register();

// 
var cerium_dioxide_slurry = VanillaFactory.createFluid("cerium_dioxide_slurry", Color.fromHex("4A2F27"));
cerium_dioxide_slurry.fillSound = <soundevent:block.anvil.place>;
cerium_dioxide_slurry.register();

// 
var crude_rhodium_slurry = VanillaFactory.createFluid("crude_rhodium_slurry", Color.fromHex("B8B8B8"));
crude_rhodium_slurry.fillSound = <soundevent:block.anvil.place>;
crude_rhodium_slurry.register();

//
var rhodium_filter_cake_slurry = VanillaFactory.createFluid("rhodium_filter_cake_slurry", Color.fromHex("A0A0A0")); 
rhodium_filter_cake_slurry.fillSound = <soundevent:block.anvil.place>;
rhodium_filter_cake_slurry.register();

//
var rhodium_slurry = VanillaFactory.createFluid("rhodium_slurry", Color.fromHex("888888")); 
rhodium_slurry.fillSound = <soundevent:block.anvil.place>;
rhodium_slurry.register();

//
var rhodium_nitrate = VanillaFactory.createFluid("rhodium_nitrate", Color.fromHex("E6E600")); 
rhodium_nitrate.fillSound = <soundevent:block.anvil.place>;
rhodium_nitrate.register();

//
var rhodium_chloride = VanillaFactory.createFluid("rhodium_chloride", Color.fromHex("0099CC")); 
rhodium_chloride.fillSound = <soundevent:block.anvil.place>;
rhodium_chloride.register();

//
var rhodium_sulfate = VanillaFactory.createFluid("rhodium_sulfate", Color.fromHex("FFFF00")); 
rhodium_sulfate.fillSound = <soundevent:block.anvil.place>;
rhodium_sulfate.register();

// 
var ruthenium_slurry = VanillaFactory.createFluid("ruthenium_slurry", Color.fromHex("707070")); 
ruthenium_slurry.fillSound = <soundevent:block.anvil.place>;
ruthenium_slurry.register();

//
var sodium_ruthenate = VanillaFactory.createFluid("sodium_ruthenate", Color.fromHex("CC0000")); 
sodium_ruthenate.fillSound = <soundevent:block.anvil.place>;
sodium_ruthenate.register();

//
var ruthenium_tetroxide = VanillaFactory.createFluid("ruthenium_tetroxide", Color.fromHex("FF6600")); 
ruthenium_tetroxide.fillSound = <soundevent:block.anvil.place>;
ruthenium_tetroxide.register();

// 
var potassium_pyrosulfate_fluid = VanillaFactory.createFluid("potassium_pyrosulfate_fluid", Color.fromHex("F0F0F0")); 
potassium_pyrosulfate_fluid.fillSound = <soundevent:block.anvil.place>;
potassium_pyrosulfate_fluid.register();

// 1. 晶蓝素
var crystal_blue_essence = VanillaFactory.createFluid("crystal_blue_essence", Color.fromHex("66CCFF")); 
crystal_blue_essence.fillSound = <soundevent:block.anvil.place>;
crystal_blue_essence.register();

// 2. 虚化晶蓝
var ethereal_crystal_blue = VanillaFactory.createFluid("ethereal_crystal_blue", Color.fromHex("99DDFF")); 
ethereal_crystal_blue.fillSound = <soundevent:block.anvil.place>;
ethereal_crystal_blue.register();

// 3. 色彩晶蓝素
var chroma_crystal_blue_essence = VanillaFactory.createFluid("chroma_crystal_blue_essence", Color.fromHex("FF66FF")); 
chroma_crystal_blue_essence.fillSound = <soundevent:block.anvil.place>;
chroma_crystal_blue_essence.register();

// 4. 离子晶蓝钛
var ionic_crystal_blue_titanium = VanillaFactory.createFluid("ionic_crystal_blue_titanium", Color.fromHex("44AAFF")); 
ionic_crystal_blue_titanium.fillSound = <soundevent:block.anvil.place>;
ionic_crystal_blue_titanium.register();

// 5. 胶体晶蓝
var colloid_crystal_blue = VanillaFactory.createFluid("colloid_crystal_blue", Color.fromHex("BBEeff")); 
colloid_crystal_blue.fillSound = <soundevent:block.anvil.place>;
colloid_crystal_blue.register();