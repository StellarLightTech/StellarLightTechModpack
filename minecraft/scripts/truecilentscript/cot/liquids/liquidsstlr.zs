#priority 4820

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Fluid;

import mods.contenttweaker.Color;

//ttt
var aquaregia_liquids = VanillaFactory.createFluid("aquaregia_liquids", Color.fromHex("AF8300"));
aquaregia_liquids.fillSound = <soundevent:block.anvil.place>;
aquaregia_liquids.temperature = 20000;
aquaregia_liquids.gaseous = true;
aquaregia_liquids.density = 1200;
aquaregia_liquids.register();

//tttt
var nano_gold = VanillaFactory.createFluid("nano_gold", Color.fromHex("FCF400"));
nano_gold.fillSound = <soundevent:block.anvil.place>;
nano_gold.temperature = 2500;
nano_gold.density = 200;
nano_gold.register();


//ttttt
var gold_extract = VanillaFactory.createFluid("gold_extract", Color.fromHex("00FF2E"));
gold_extract.fillSound = <soundevent:block.anvil.place>;
gold_extract.temperature = 200;
gold_extract.density = 7500;
gold_extract.register();


//tttttt
var gold_solution = VanillaFactory.createFluid("gold_solution", Color.fromHex("FCA800"));
gold_solution.fillSound = <soundevent:block.anvil.place>;
gold_solution.temperature = 200;
gold_solution.density = 500;
gold_solution.register();

//ttttttt
var stibium_matter = VanillaFactory.createFluid("stibium_matter", Color.fromHex("6A8A9A"));
stibium_matter.fillSound = <soundevent:block.anvil.place>;
stibium_matter.temperature = 200;
stibium_matter.density = 5000;
stibium_matter.register();

//tttttttt
var cesium_matter = VanillaFactory.createFluid("cesium_matter", Color.fromHex("7D9DAD"));
cesium_matter.fillSound = <soundevent:block.anvil.place>;
cesium_matter.temperature = 200;
cesium_matter.density = 5000;
cesium_matter.register();

//ttttttttt
var calcium_matter = VanillaFactory.createFluid("calcium_matter", Color.fromHex("597989"));
calcium_matter.fillSound = <soundevent:block.anvil.place>;
calcium_matter.temperature = 200;
calcium_matter.density = 5000;
calcium_matter.register();

//NOO
var nitrogen_dioxide = VanillaFactory.createFluid("nitrogen_dioxide", Color.fromHex("8A630A"));
nitrogen_dioxide.fillSound = <soundevent:block.anvil.place>;
nitrogen_dioxide.gaseous = true;
nitrogen_dioxide.register();


//NO
var nitric_oxide = VanillaFactory.createFluid("nitric_oxide", Color.fromHex("FFFFFF"));
nitric_oxide.fillSound = <soundevent:block.anvil.place>;
nitric_oxide.gaseous = true;
nitric_oxide.register();

//ACID
var nitric_acid = VanillaFactory.createFluid("nitric_acid", Color.fromHex("B5830D"));
nitric_acid.fillSound = <soundevent:block.anvil.place>;
nitric_acid.register();

//ACIDMIX
var acid_mixedliquids = VanillaFactory.createFluid("acid_mixedliquids", Color.fromHex("00BFFF"));
acid_mixedliquids.fillSound = <soundevent:block.anvil.place>;
acid_mixedliquids.register();

//MATTERN
var netherite_liquids = VanillaFactory.createFluid("netherite_liquids", Color.fromHex("393536"));
netherite_liquids.fillSound = <soundevent:block.anvil.place>;
netherite_liquids.temperature = 2000;
netherite_liquids.register();

//MATTERE
var end_liquids = VanillaFactory.createFluid("end_liquids", Color.fromHex("904EBE"));
end_liquids.fillSound = <soundevent:block.anvil.place>;
end_liquids.temperature = 2000;
end_liquids.register();

//MATTERA
var abyssal_liquids = VanillaFactory.createFluid("abyssal_liquids", Color.fromHex("14BBA1"));
abyssal_liquids.fillSound = <soundevent:block.anvil.place>;
abyssal_liquids.temperature = 2000;
abyssal_liquids.register();

//MATTERT
var transcendent_metal_liquids = VanillaFactory.createFluid("transcendent_metal_liquids", Color.fromHex("222222"));
transcendent_metal_liquids.fillSound = <soundevent:block.anvil.place>;
transcendent_metal_liquids.temperature = 2000;
transcendent_metal_liquids.register();

//MATTEREND
var end_element = VanillaFactory.createFluid("end_element", Color.fromHex("A28FDF"));
end_element.fillSound = <soundevent:block.anvil.place>;
end_element.register();

//MATTERTIME
var time_liquids = VanillaFactory.createFluid("time_liquids", Color.fromHex("FDF820"));
time_liquids.fillSound = <soundevent:block.anvil.place>;
time_liquids.flowingLocation = "contenttweaker:fluids/time_liquids";
time_liquids.stillLocation = "contenttweaker:fluids/time_liquids";
time_liquids.colorize = false;
time_liquids.register();


//MATTEROF
var fluorine_oxidation_netherite_liquids = VanillaFactory.createFluid("fluorine_oxidation_netherite_liquids", Color.fromHex("393506"));
fluorine_oxidation_netherite_liquids.fillSound = <soundevent:block.anvil.place>;
fluorine_oxidation_netherite_liquids.temperature = 4000;
fluorine_oxidation_netherite_liquids.register();

//MATTERSPACE
var space_liquids = VanillaFactory.createFluid("space_liquids", Color.fromHex("ffffff").getIntColor());
space_liquids.fillSound = <soundevent:block.anvil.place>;
space_liquids.flowingLocation = "contenttweaker:fluids/space_liquids";
space_liquids.stillLocation = "contenttweaker:fluids/space_liquids";
space_liquids.luminosity = 15;
space_liquids.colorize = false;
space_liquids.register();

//MATTERDIAMOND
var grinding_fluid = VanillaFactory.createFluid("grinding_fluid", Color.fromHex("9dfcff").getIntColor());
grinding_fluid.fillSound = <soundevent:block.anvil.place>;
grinding_fluid.flowingLocation = "contenttweaker:fluids/grinding_fluid";
grinding_fluid.stillLocation = "contenttweaker:fluids/grinding_fluid";
grinding_fluid.luminosity = 5;
grinding_fluid.colorize = false;
grinding_fluid.register();

//MATTERBEDROCK
var bedrock_liquids = VanillaFactory.createFluid("bedrock_liquids", Color.fromHex("001122"));
bedrock_liquids.fillSound = <soundevent:block.anvil.place>;
bedrock_liquids.temperature = 2000;
bedrock_liquids.register();

//COLLOID
var stellar_colloid = VanillaFactory.createFluid("stellar_colloid", Color.fromHex("0044ff"));
stellar_colloid.fillSound = <soundevent:block.anvil.place>;
stellar_colloid.temperature = 2000;
stellar_colloid.register();

//COLLOIDHOT
var hot_stellar_colloid = VanillaFactory.createFluid("hot_stellar_colloid", Color.fromHex("aa44ff"));
hot_stellar_colloid.fillSound = <soundevent:block.anvil.place>;
hot_stellar_colloid.temperature = 6000;
hot_stellar_colloid.register();

//SUN
var sun_liquids = VanillaFactory.createFluid("sun_liquids", Color.fromHex("ffffff").getIntColor());
sun_liquids.fillSound = <soundevent:block.anvil.place>;
sun_liquids.flowingLocation = "contenttweaker:fluids/sun_liquids";
sun_liquids.stillLocation = "contenttweaker:fluids/sun_liquids";
sun_liquids.luminosity = 15;
sun_liquids.temperature = 1500000;
sun_liquids.colorize = false;
sun_liquids.register();

//SUNOUT
var sun_out_liquids = VanillaFactory.createFluid("sun_out_liquids", Color.fromHex("ffffff").getIntColor());
sun_out_liquids.fillSound = <soundevent:block.anvil.place>;
sun_out_liquids.flowingLocation = "contenttweaker:fluids/sun_out_liquids";
sun_out_liquids.stillLocation = "contenttweaker:fluids/sun_out_liquids";
sun_out_liquids.luminosity = 15;
sun_out_liquids.temperature = 200000;
sun_out_liquids.colorize = false;
sun_out_liquids.register();


//Nv
var nv_liquids = VanillaFactory.createFluid("nv_liquids", Color.fromHex("F4A9AA"));
nv_liquids.fillSound = <soundevent:block.anvil.place>;
nv_liquids.flowingLocation = "contenttweaker:fluids/nv_liquids";
nv_liquids.stillLocation = "contenttweaker:fluids/nv_liquids";
nv_liquids.colorize = false;
nv_liquids.register();

//ORIGIN
var origin_liquids = VanillaFactory.createFluid("origin_liquids", Color.fromHex("F4A9AA"));
origin_liquids.fillSound = <soundevent:block.anvil.place>;
origin_liquids.temperature = 800000000;
origin_liquids.flowingLocation = "contenttweaker:fluids/origin_liquids";
origin_liquids.stillLocation = "contenttweaker:fluids/origin_liquids";
origin_liquids.colorize = false;
origin_liquids.register();

//RAINBOW
var rainbow_metal_liquids = VanillaFactory.createFluid("rainbow_metal_liquids", Color.fromHex("F4A9AA"));
rainbow_metal_liquids.fillSound = <soundevent:block.anvil.place>;
rainbow_metal_liquids.temperature = 10000;
rainbow_metal_liquids.flowingLocation = "contenttweaker:fluids/rainbow_metal_liquids";
rainbow_metal_liquids.stillLocation = "contenttweaker:fluids/rainbow_metal_liquids";
rainbow_metal_liquids.colorize = false;
rainbow_metal_liquids.register();

//PROTEIN
var nv_all_protein = VanillaFactory.createFluid("nv_all_protein", Color.fromHex("F4A9AA"));
nv_all_protein.fillSound = <soundevent:block.anvil.place>;
nv_all_protein.flowingLocation = "contenttweaker:fluids/nv_all_protein";
nv_all_protein.stillLocation = "contenttweaker:fluids/nv_all_protein";
nv_all_protein.colorize = false;
nv_all_protein.register();

//PRISMATIC
var prismatic_acid = VanillaFactory.createFluid("prismatic_acid", Color.fromHex("F4A9AA"));
prismatic_acid.fillSound = <soundevent:block.anvil.place>;
prismatic_acid.flowingLocation = "contenttweaker:fluids/prismatic_acid";
prismatic_acid.stillLocation = "contenttweaker:fluids/prismatic_acid";
prismatic_acid.colorize = false;
prismatic_acid.register();

//QUARK
var quark_liquids = VanillaFactory.createFluid("quark_liquids", Color.fromHex("F4A9AA"));
quark_liquids.fillSound = <soundevent:block.anvil.place>;
quark_liquids.flowingLocation = "contenttweaker:fluids/quark_liquids";
quark_liquids.stillLocation = "contenttweaker:fluids/quark_liquids";
quark_liquids.colorize = false;
quark_liquids.register();

//DYSTOPIA
var dystopia = VanillaFactory.createFluid("dystopia", Color.fromHex("F4A9AA"));
dystopia.fillSound = <soundevent:block.anvil.place>;
dystopia.flowingLocation = "contenttweaker:fluids/dystopia";
dystopia.stillLocation = "contenttweaker:fluids/dystopia";
dystopia.colorize = false;
dystopia.register();

//
var end = VanillaFactory.createFluid("end", Color.fromHex("000000"));
end.fillSound = <soundevent:block.anvil.place>;
end.flowingLocation = "contenttweaker:fluids/end";
end.stillLocation = "contenttweaker:fluids/end";
end.colorize = false;
end.register();

//
var eternity = VanillaFactory.createFluid("eternity", Color.fromHex("000000"));
eternity.fillSound = <soundevent:block.anvil.place>;
eternity.flowingLocation = "contenttweaker:fluids/eternity";
eternity.stillLocation = "contenttweaker:fluids/eternity";
eternity.colorize = false;
eternity.register();

//
var enzyme_uu= VanillaFactory.createFluid("enzyme_uu", Color.fromHex("000000"));
enzyme_uu.fillSound = <soundevent:block.anvil.place>;
enzyme_uu.flowingLocation = "contenttweaker:fluids/enzyme_uu";
enzyme_uu.stillLocation = "contenttweaker:fluids/enzyme_uu";
enzyme_uu.colorize = false;
enzyme_uu.register();

//铷
var rubidium = VanillaFactory.createFluid("rubidium", Color.fromHex("85754E"));
rubidium.fillSound = <soundevent:block.anvil.place>;
rubidium.register();


// 高纯玻碳流体
var high_purity_vitreous_carbon_fluid = VanillaFactory.createFluid("high_purity_vitreous_carbon_fluid", Color.fromHex("121212"));
high_purity_vitreous_carbon_fluid.fillSound = <soundevent:block.anvil.place>;
high_purity_vitreous_carbon_fluid.register();

// 沉积纳米碳流体
var deposited_nanocarbon_fluid = VanillaFactory.createFluid("deposited_nanocarbon_fluid", Color.fromHex("0A0A0A"));
deposited_nanocarbon_fluid.fillSound = <soundevent:block.anvil.place>;
deposited_nanocarbon_fluid.register();

// 碳纳米管液
var carbon_nanotube_fluid = VanillaFactory.createFluid("carbon_nanotube_fluid", Color.fromHex("101010"));
carbon_nanotube_fluid.fillSound = <soundevent:block.anvil.place>;
carbon_nanotube_fluid.register();

// 磁物质流体
var magnetic_matter_fluid = VanillaFactory.createFluid("magnetic_matter_fluid", Color.fromHex("40C0F0"));
magnetic_matter_fluid.fillSound = <soundevent:block.anvil.place>;
magnetic_matter_fluid.flowingLocation = "contenttweaker:fluids/magnetic_matter_fluid";
magnetic_matter_fluid.stillLocation = "contenttweaker:fluids/magnetic_matter_fluid";
magnetic_matter_fluid.colorize = false;
magnetic_matter_fluid.register();

// 甜蜜素流体
var saccharin_fluid = VanillaFactory.createFluid("saccharin_fluid", Color.fromHex("FFA0D0"));
saccharin_fluid.fillSound = <soundevent:block.anvil.place>;
saccharin_fluid.flowingLocation = "contenttweaker:fluids/saccharin_fluid";
saccharin_fluid.stillLocation = "contenttweaker:fluids/saccharin_fluid";
saccharin_fluid.colorize = false;
saccharin_fluid.register();

// 苯酚
var phenol_liquids = VanillaFactory.createFluid("phenol_liquids", Color.fromHex("F5F5DC"));
phenol_liquids.fillSound = <soundevent:block.anvil.place>;
phenol_liquids.register();

// 苯磺酸
var benzenesulfonic_acid = VanillaFactory.createFluid("benzenesulfonic_acid", Color.fromHex("FFB6C1"));
benzenesulfonic_acid.fillSound = <soundevent:block.anvil.place>;
benzenesulfonic_acid.register();

// 双酚A
var bisphenol_a = VanillaFactory.createFluid("bisphenol_a", Color.fromHex("E6E6FA"));
bisphenol_a.fillSound = <soundevent:block.anvil.place>;
bisphenol_a.register();

// 环氧氯丙烷
var epichlorohydrin = VanillaFactory.createFluid("epichlorohydrin", Color.fromHex("87CEEB"));
epichlorohydrin.fillSound = <soundevent:block.anvil.place>;
epichlorohydrin.register();

// 拉多X气
var radox_gas = VanillaFactory.createFluid("radox_gas", Color.fromHex("D8BFD8"));
radox_gas.fillSound = <soundevent:block.anvil.place>;
radox_gas.register();

// 轻拉多X
var light_radox = VanillaFactory.createFluid("light_radox", Color.fromHex("E6E6FA"));
light_radox.fillSound = <soundevent:block.anvil.place>;
light_radox.register();

// 重拉多X
var heavy_radox = VanillaFactory.createFluid("heavy_radox", Color.fromHex("9370DB"));
heavy_radox.fillSound = <soundevent:block.anvil.place>;
heavy_radox.register();

// 超重拉多X
var super_heavy_radox = VanillaFactory.createFluid("super_heavy_radox", Color.fromHex("551A8B"));
super_heavy_radox.fillSound = <soundevent:block.anvil.place>;
super_heavy_radox.register();

// 裂化拉多X
var cracked_radox = VanillaFactory.createFluid("cracked_radox", Color.fromHex("9932CC"));
cracked_radox.fillSound = <soundevent:block.anvil.place>;
cracked_radox.register();

// 拉多X聚合物 流体
var radox_polymer = VanillaFactory.createFluid("radox_polymer", Color.fromHex("6A0DAD"));
radox_polymer.fillSound = <soundevent:block.anvil.place>;
radox_polymer.register();

// 异氙 Xenoxene
var xenoxene = VanillaFactory.createFluid("xenoxene", Color.fromHex("6A5ACD"));
xenoxene.fillSound = <soundevent:block.anvil.place>;
xenoxene.register();

// 乙酸
var acetic_acid = VanillaFactory.createFluid("acetic_acid", Color.fromHex("F0D840"));
acetic_acid.fillSound = <soundevent:block.anvil.place>;
acetic_acid.register();

// 乙酸乙烯酯
var vinyl_acetate = VanillaFactory.createFluid("vinyl_acetate", Color.fromHex("80D0D0"));
vinyl_acetate.fillSound = <soundevent:block.anvil.place>;
vinyl_acetate.register();

// 聚乙酸乙烯酯
var polyvinyl_acetate = VanillaFactory.createFluid("polyvinyl_acetate", Color.fromHex("D0B080"));
polyvinyl_acetate.fillSound = <soundevent:block.anvil.place>;
polyvinyl_acetate.register();

// 白乳胶（亮蓝白）
var white_latex_glue = VanillaFactory.createFluid("white_latex_glue", Color.fromHex("F0F9FF"));
white_latex_glue.fillSound = <soundevent:block.anvil.place>;
white_latex_glue.register();

// 乳化剂
var emulsifier = VanillaFactory.createFluid("emulsifier", Color.fromHex("B080E0"));
emulsifier.fillSound = <soundevent:block.anvil.place>;
emulsifier.register();

// 502 强力胶（米黄色）
var super_glue_502 = VanillaFactory.createFluid("super_glue_502", Color.fromHex("F5E6B8"));
super_glue_502.fillSound = <soundevent:block.anvil.place>;
super_glue_502.register();

// 环氧树脂
var epoxy_resin = VanillaFactory.createFluid("epoxy_resin", Color.fromHex("F5DAA6"));
epoxy_resin.fillSound = <soundevent:block.anvil.place>;
epoxy_resin.register();

// 氢氰酸（淡青柠绿）
var hydrogen_cyanide = VanillaFactory.createFluid("hydrogen_cyanide", Color.fromHex("87E8DE"));
hydrogen_cyanide.fillSound = <soundevent:block.anvil.place>;
hydrogen_cyanide.register();

// 氰化钠（深草绿）
var sodium_cyanide = VanillaFactory.createFluid("sodium_cyanide", Color.fromHex("32CD32"));
sodium_cyanide.fillSound = <soundevent:block.anvil.place>;
sodium_cyanide.register();

// 一氯乙酸（中等草绿色）
var monochloroacetic_acid = VanillaFactory.createFluid("monochloroacetic_acid", Color.fromHex("228B22"));
monochloroacetic_acid.fillSound = <soundevent:block.anvil.place>;
monochloroacetic_acid.register();

// 氰乙酸（深青绿色）
var cyanoacetic_acid = VanillaFactory.createFluid("cyanoacetic_acid", Color.fromHex("009966"));
cyanoacetic_acid.fillSound = <soundevent:block.anvil.place>;
cyanoacetic_acid.register();

// 飞升酸 (Celestic Acid，一元酸，架空元素 Celestium)
var celestic_acid = VanillaFactory.createFluid("celestic_acid", Color.fromHex("B5FF7F"));
celestic_acid.fillSound = <soundevent:block.anvil.place>;
celestic_acid.register();

// 粗制飞升酸流体
var crude_celestic_acid = VanillaFactory.createFluid("crude_celestic_acid", Color.fromHex("A8F272"));
crude_celestic_acid.fillSound = <soundevent:block.anvil.place>;
crude_celestic_acid.register();

// 澄清酸液
var clarified_celestic_acid = VanillaFactory.createFluid("clarified_celestic_acid", Color.fromHex("AFF779"));
clarified_celestic_acid.fillSound = <soundevent:block.anvil.place>;
clarified_celestic_acid.register();

// 活化飞升酸流体
var activated_celestic_acid = VanillaFactory.createFluid("activated_celestic_acid", Color.fromHex("BDFF8C"));
activated_celestic_acid.fillSound = <soundevent:block.anvil.place>;
activated_celestic_acid.register();

// 飞升基羟基乙酸
var celestic_hydroxyacetic_acid = VanillaFactory.createFluid("celestic_hydroxyacetic_acid", Color.fromHex("B0F87A"));
celestic_hydroxyacetic_acid.fillSound = <soundevent:block.anvil.place>;
celestic_hydroxyacetic_acid.register();

// 飞升基丙二酸
var celestic_malonic_acid = VanillaFactory.createFluid("celestic_malonic_acid", Color.fromHex("B3FA7D"));
celestic_malonic_acid.fillSound = <soundevent:block.anvil.place>;
celestic_malonic_acid.register();

// 飞升基苯甲酸
var celestic_benzoic_acid = VanillaFactory.createFluid("celestic_benzoic_acid", Color.fromHex("B6FC80"));
celestic_benzoic_acid.fillSound = <soundevent:block.anvil.place>;
celestic_benzoic_acid.register();

// 飞升基丙二酸甲酯
var methyl_celestic_malonate = VanillaFactory.createFluid("methyl_celestic_malonate", Color.fromHex("B9FE83"));
methyl_celestic_malonate.fillSound = <soundevent:block.anvil.place>;
methyl_celestic_malonate.register();

// 飞升基丁二酸
var celestic_succinic_acid = VanillaFactory.createFluid("celestic_succinic_acid", Color.fromHex("BCFF86"));
celestic_succinic_acid.fillSound = <soundevent:block.anvil.place>;
celestic_succinic_acid.register();

// 复合飞升羧酸
var composite_celestic_carboxylic_acid = VanillaFactory.createFluid("composite_celestic_carboxylic_acid", Color.fromHex("BFFF89"));
composite_celestic_carboxylic_acid.fillSound = <soundevent:block.anvil.place>;
composite_celestic_carboxylic_acid.register();

// 飞升基聚酯酸
var celestic_polyester_acid = VanillaFactory.createFluid("celestic_polyester_acid", Color.fromHex("C2FF8C"));
celestic_polyester_acid.fillSound = <soundevent:block.anvil.place>;
celestic_polyester_acid.register();

// 聚合有机飞升Og（塑料）
var polymeric_organic_celestic_og = VanillaFactory.createFluid("polymeric_organic_celestic_og", Color.fromHex("B5FFFF"));
polymeric_organic_celestic_og.fillSound = <soundevent:block.anvil.place>;
polymeric_organic_celestic_og.register();

// 飞升菌发酵物
var ascension_mushroom_broth = VanillaFactory.createFluid("ascension_mushroom_broth", Color.fromHex("4BE7A0"));
ascension_mushroom_broth.fillSound = <soundevent:block.anvil.place>;
ascension_mushroom_broth.register();

// 钝化异氙 (灰色特种流体)
var passivated_xenoxene = VanillaFactory.createFluid("passivated_xenoxene", Color.fromHex("8C9299"));
passivated_xenoxene.fillSound = <soundevent:block.anvil.place>;
passivated_xenoxene.register();

// 粗制拉多X（紫色流体）
var crude_radox = VanillaFactory.createFluid("crude_radox", Color.fromHex("9370DB"));
crude_radox.fillSound = <soundevent:block.anvil.place>;
crude_radox.register();

// 超轻拉多X（浅紫色流体）
var ultralight_radox = VanillaFactory.createFluid("ultralight_radox", Color.fromHex("B685F2"));
ultralight_radox.fillSound = <soundevent:block.anvil.place>;
ultralight_radox.register();

// 氰乙酸乙酯 | Ethyl Cyanoacetate
var ethyl_cyanoacetate = VanillaFactory.createFluid("ethyl_cyanoacetate", Color.fromHex("4FC3F7"));
ethyl_cyanoacetate.fillSound = <soundevent:block.anvil.place>;
ethyl_cyanoacetate.register();

// 酸性重铬酸钾
var acid_potassium_dichromate = VanillaFactory.createFluid("acid_potassium_dichromate", Color.fromHex("FF6600"));
acid_potassium_dichromate.fillSound = <soundevent:block.anvil.place>;
acid_potassium_dichromate.register();

// 亚稳态Og流体
var metastable_oganesson = VanillaFactory.createFluid("metastable_oganesson", Color.fromHex("2A3F99"));
metastable_oganesson.fillSound = <soundevent:block.anvil.place>;
metastable_oganesson.register();

// 锎
var californium_liquids = VanillaFactory.createFluid("californium_liquids", Color.fromHex("8A8A8A"));
californium_liquids.fillSound = <soundevent:block.anvil.place>;
californium_liquids.register();

// 镨
var praseodymium_liquids = VanillaFactory.createFluid("praseodymium_liquids", Color.fromHex("6BB370"));
praseodymium_liquids.fillSound = <soundevent:block.anvil.place>;
praseodymium_liquids.register();

// T1 - 深蓝
var ultima_catalyst_t1 = VanillaFactory.createFluid("ultima_catalyst_t1", Color.fromHex("1A5FFF"));
ultima_catalyst_t1.fillSound = <soundevent:block.anvil.place>;
ultima_catalyst_t1.register();

// T2 - 紫色
var ultima_catalyst_t2 = VanillaFactory.createFluid("ultima_catalyst_t2", Color.fromHex("9D28FF"));
ultima_catalyst_t2.fillSound = <soundevent:block.anvil.place>;
ultima_catalyst_t2.register();

// T3 - 青色
var ultima_catalyst_t3 = VanillaFactory.createFluid("ultima_catalyst_t3", Color.fromHex("00FFE1"));
ultima_catalyst_t3.fillSound = <soundevent:block.anvil.place>;
ultima_catalyst_t3.register();

// T4 - 亮橙
var ultima_catalyst_t4 = VanillaFactory.createFluid("ultima_catalyst_t4", Color.fromHex("FF7F00"));
ultima_catalyst_t4.fillSound = <soundevent:block.anvil.place>;
ultima_catalyst_t4.register();

// T5 - 亮红
var ultima_catalyst_t5 = VanillaFactory.createFluid("ultima_catalyst_t5", Color.fromHex("FF2D2D"));
ultima_catalyst_t5.fillSound = <soundevent:block.anvil.place>;
ultima_catalyst_t5.register();

// 丙酮氰醇（ACH）剧毒·浅灰青
var acetone_cyanohydrin = VanillaFactory.createFluid("acetone_cyanohydrin", Color.fromHex("87A3A9"));
acetone_cyanohydrin.fillSound = <soundevent:block.anvil.place>;
acetone_cyanohydrin.register();

// 甲基丙烯酰胺硫酸盐（强酸性中间体·暗黄褐）
var methacrylamide_sulfate = VanillaFactory.createFluid("methacrylamide_sulfate", Color.fromHex("947842"));
methacrylamide_sulfate.fillSound = <soundevent:block.anvil.place>;
methacrylamide_sulfate.register();

// 甲基丙烯酸 MAA（高纯酸·清透浅紫）
var methacrylic_acid = VanillaFactory.createFluid("methacrylic_acid", Color.fromHex("C9B8E8"));
methacrylic_acid.fillSound = <soundevent:block.anvil.place>;
methacrylic_acid.register();

// MMA粗单体（原料单体·极淡蓝）
var mma_crude = VanillaFactory.createFluid("mma_crude", Color.fromHex("D0E8F8"));
mma_crude.fillSound = <soundevent:block.anvil.place>;
mma_crude.register();

// 亚克力聚合原液(最终涂料/浇筑液·乳白柔光)
var pmma_liquid = VanillaFactory.createFluid("pmma_liquid", Color.fromHex("F0F4F9"));
pmma_liquid.fillSound = <soundevent:block.anvil.place>;
pmma_liquid.register();

//超维度残留
var ultimate_residue = VanillaFactory.createFluid("ultimate_residue", Color.fromHex("2A2A2A"));
ultimate_residue.fillSound = <soundevent:block.anvil.place>;
ultimate_residue.flowingLocation = "contenttweaker:fluids/ultimate_residue";
ultimate_residue.stillLocation = "contenttweaker:fluids/ultimate_residue";
ultimate_residue.colorize = false;
ultimate_residue.register();

//扩大化空间流体
var spatial_fluid = VanillaFactory.createFluid("spatial_fluid", Color.fromHex("2A2A2A"));
spatial_fluid.fillSound = <soundevent:block.anvil.place>;
spatial_fluid.flowingLocation = "contenttweaker:fluids/spatial_fluid";
spatial_fluid.stillLocation = "contenttweaker:fluids/spatial_fluid";
spatial_fluid.colorize = false;
spatial_fluid.register();

//富快子时间流体
var temporal_fluid = VanillaFactory.createFluid("temporal_fluid", Color.fromHex("2A2A2A"));
temporal_fluid.fillSound = <soundevent:block.anvil.place>;
temporal_fluid.flowingLocation = "contenttweaker:fluids/temporal_fluid";
temporal_fluid.stillLocation = "contenttweaker:fluids/temporal_fluid";
temporal_fluid.colorize = false;
temporal_fluid.register();

//无损声子传输介质
var phonon_medium = VanillaFactory.createFluid("phonon_medium", Color.fromHex("2A2A2A"));
phonon_medium.fillSound = <soundevent:block.anvil.place>;
phonon_medium.flowingLocation = "contenttweaker:fluids/phonon_medium";
phonon_medium.stillLocation = "contenttweaker:fluids/phonon_medium";
phonon_medium.colorize = false;
phonon_medium.register();

//饱和声子晶体
var phonon_crystal_solution = VanillaFactory.createFluid("phonon_crystal_solution", Color.fromHex("2A2A2A"));
phonon_crystal_solution.fillSound = <soundevent:block.anvil.place>;
phonon_crystal_solution.flowingLocation = "contenttweaker:fluids/phonon_crystal_solution";
phonon_crystal_solution.stillLocation = "contenttweaker:fluids/phonon_crystal_solution";
phonon_crystal_solution.colorize = false;
phonon_crystal_solution.register();

//月之解离
var lunar_dissolution = VanillaFactory.createFluid("lunar_dissolution", Color.fromHex("2A2A2A"));
lunar_dissolution.fillSound = <soundevent:block.anvil.place>;
lunar_dissolution.flowingLocation = "contenttweaker:fluids/lunar_dissolution";
lunar_dissolution.stillLocation = "contenttweaker:fluids/lunar_dissolution";
lunar_dissolution.colorize = false;
lunar_dissolution.register();

//星体乙烯
var stellar_ethylene = VanillaFactory.createFluid("stellar_ethylene", Color.fromHex("2A2A2A"));
stellar_ethylene.fillSound = <soundevent:block.anvil.place>;
stellar_ethylene.flowingLocation = "contenttweaker:fluids/stellar_ethylene";
stellar_ethylene.stillLocation = "contenttweaker:fluids/stellar_ethylene";
stellar_ethylene.colorize = false;
stellar_ethylene.register();

// 拉多X裂化浮月矿浆（微紫色调）
var radox_cracked_floatium_slurry = VanillaFactory.createFluid("radox_cracked_floatium_slurry", Color.fromHex("B8A0E0"));
radox_cracked_floatium_slurry.fillSound = <soundevent:block.anvil.place>;
radox_cracked_floatium_slurry.register();

// 海晶酸浮月（天蓝色调）
var prismatic_acid_floatium = VanillaFactory.createFluid("prismatic_acid_floatium", Color.fromHex("7EC8E0"));
prismatic_acid_floatium.fillSound = <soundevent:block.anvil.place>;
prismatic_acid_floatium.register();

// 海晶酸铯（蓝绿色调，铯元素赋予轻微绿相）
var prismatic_acid_cesium = VanillaFactory.createFluid("prismatic_acid_cesium", Color.fromHex("5AA9C9"));
prismatic_acid_cesium.fillSound = <soundevent:block.anvil.place>;
prismatic_acid_cesium.register();

// 浮月
var floatium_liquids = VanillaFactory.createFluid("floatium_liquids", Color.fromHex("3A8CFF"));
floatium_liquids.fillSound = <soundevent:block.anvil.place>;
floatium_liquids.register();

// 量子物质浆（亮绿色）
var quantum_matter_slurry = VanillaFactory.createFluid("quantum_matter_slurry", Color.fromHex("39FF14"));
quantum_matter_slurry.fillSound = <soundevent:block.anvil.place>;
quantum_matter_slurry.register();

// 远古岩石浆
var ancient_stone_slurry = VanillaFactory.createFluid("ancient_stone_slurry", Color.fromHex("292224"));
ancient_stone_slurry.fillSound = <soundevent:block.anvil.place>;
ancient_stone_slurry.register();

// 特种导热浆
var special_thermoconducting_slurry = VanillaFactory.createFluid("special_thermoconducting_slurry", Color.fromHex("992224"));
special_thermoconducting_slurry.fillSound = <soundevent:block.anvil.place>;
special_thermoconducting_slurry.register();

