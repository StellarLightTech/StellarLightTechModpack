

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Fluid;

import mods.contenttweaker.Color;

//
var emberstoneliquids = VanillaFactory.createFluid("emberstoneliquids", Color.fromHex("FF6633"));
emberstoneliquids.fillSound = <soundevent:block.anvil.place>;
emberstoneliquids.density = 1200;
emberstoneliquids.register();

//
var sulfur_dichloride = VanillaFactory.createFluid("sulfur_dichloride", Color.fromHex("AF0083"));
sulfur_dichloride.fillSound = <soundevent:block.anvil.place>;
sulfur_dichloride.temperature = 20000;
sulfur_dichloride.density = 1200;
sulfur_dichloride.register();

//
var thionyl_chloride = VanillaFactory.createFluid("thionyl_chloride", Color.fromHex("FC00F4"));
thionyl_chloride.fillSound = <soundevent:block.anvil.place>;
thionyl_chloride.temperature = 2500;
thionyl_chloride.density = 200;
thionyl_chloride.register();


//
var p_phthalic_acid = VanillaFactory.createFluid("p_phthalic_acid", Color.fromHex("FF2E00"));
p_phthalic_acid.fillSound = <soundevent:block.anvil.place>;
p_phthalic_acid.temperature = 200;
p_phthalic_acid.density = 7500;
p_phthalic_acid.register();


//
var terephthaloyl_chloride = VanillaFactory.createFluid("terephthaloyl_chloride", Color.fromHex("A800FC"));
terephthaloyl_chloride.fillSound = <soundevent:block.anvil.place>;
terephthaloyl_chloride.temperature = 200;
terephthaloyl_chloride.density = 500;
terephthaloyl_chloride.register();

//
var acid_potassium_permanganate = VanillaFactory.createFluid("acid_potassium_permanganate", Color.fromHex("A066A5"));
acid_potassium_permanganate.fillSound = <soundevent:block.anvil.place>;
acid_potassium_permanganate.temperature = 25;
acid_potassium_permanganate.density = 250;
acid_potassium_permanganate.register();

//
var p_phenylenediamine = VanillaFactory.createFluid("p_phenylenediamine", Color.fromHex("638A0A"));
p_phenylenediamine.fillSound = <soundevent:block.anvil.place>;
p_phenylenediamine.register();


//
var containing_kevlar_solution = VanillaFactory.createFluid("containing_kevlar_solution", Color.fromHex("113355"));
containing_kevlar_solution.fillSound = <soundevent:block.anvil.place>;
containing_kevlar_solution.register();

//
var chloroform = VanillaFactory.createFluid("chloroform", Color.fromHex("830DB5"));
chloroform.fillSound = <soundevent:block.anvil.place>;
chloroform.register();

//
var tetrafluoroethylene = VanillaFactory.createFluid("tetrafluoroethylene", Color.fromHex("00FFAA"));
tetrafluoroethylene.fillSound = <soundevent:block.anvil.place>;
tetrafluoroethylene.register();

//
var potassium_chlorate_liquids = VanillaFactory.createFluid("potassium_chlorate_liquids", Color.fromHex("00AA77"));
potassium_chlorate_liquids.fillSound = <soundevent:block.anvil.place>;
potassium_chlorate_liquids.register();

//
var ph_liquids = VanillaFactory.createFluid("ph_liquids", Color.fromHex("449944"));
ph_liquids.fillSound = <soundevent:block.anvil.place>;
ph_liquids.register();

//
var p_ph_liquids = VanillaFactory.createFluid("p_ph_liquids", Color.fromHex("2266BB"));
p_ph_liquids.fillSound = <soundevent:block.anvil.place>;
p_ph_liquids.register();

//
var naquadah_liquids = VanillaFactory.createFluid("naquadah_liquids", Color.fromHex("66BB66"));
naquadah_liquids.fillSound = <soundevent:block.anvil.place>;
naquadah_liquids.register();

//
var thick_naquadah_liquids = VanillaFactory.createFluid("thick_naquadah_liquids", Color.fromHex("33BB33"));
thick_naquadah_liquids.density = 2000;
thick_naquadah_liquids.fillSound = <soundevent:block.anvil.place>;
thick_naquadah_liquids.register();

//
var concentrated_naquadah_liquids = VanillaFactory.createFluid("concentrated_naquadah_liquids", Color.fromHex("99FF99"));
concentrated_naquadah_liquids.density = 500;
concentrated_naquadah_liquids.fillSound = <soundevent:block.anvil.place>;
concentrated_naquadah_liquids.register();

//
var pure_naquadah_liquids = VanillaFactory.createFluid("pure_naquadah_liquids", Color.fromHex("77FF77"));
pure_naquadah_liquids.fillSound = <soundevent:block.anvil.place>;
pure_naquadah_liquids.register();

//
var naquadah_mud = VanillaFactory.createFluid("naquadah_mud", Color.fromHex("669966"));
naquadah_mud.fillSound = <soundevent:block.anvil.place>;
naquadah_mud.density = 2500;
naquadah_mud.register();

//
var phosphoric_acid = VanillaFactory.createFluid("phosphoric_acid", Color.fromHex("8899AA"));
phosphoric_acid.fillSound = <soundevent:block.anvil.place>;
phosphoric_acid.density = 500;
phosphoric_acid.register();

//
var phosphoric_mud = VanillaFactory.createFluid("phosphoric_mud", Color.fromHex("772244"));
phosphoric_mud.fillSound = <soundevent:block.anvil.place>;
phosphoric_mud.density = 2500;
phosphoric_mud.register();

// 液态铬（流体）
var liquid_chromium = VanillaFactory.createFluid("liquid_chromium", Color.fromHex("D62828"));
liquid_chromium.fillSound = <soundevent:block.anvil.place>;
liquid_chromium.register();

// 臭氧
var ozone_fluid = VanillaFactory.createFluid("ozone_fluid", Color.fromHex("003366"));
ozone_fluid.fillSound = <soundevent:block.anvil.place>;
ozone_fluid.register();

// 无菌水
var sterile_water = VanillaFactory.createFluid("sterile_water", Color.fromHex("A6B7FF"));
sterile_water.fillSound = <soundevent:block.anvil.place>;
sterile_water.register();

// 反氢气
var anti_hydrogen = VanillaFactory.createFluid("anti_hydrogen", Color.fromHex("5A38FF"));
anti_hydrogen.fillSound = <soundevent:block.anvil.place>;
anti_hydrogen.register();

// 蒽
var anthracene_fluid = VanillaFactory.createFluid("anthracene_fluid", Color.fromHex("3A2E2F"));
anthracene_fluid.fillSound = <soundevent:block.anvil.place>;
anthracene_fluid.register();

// 蒽醌
var anthraquinone_fluid = VanillaFactory.createFluid("anthraquinone_fluid", Color.fromHex("4B3832"));
anthraquinone_fluid.fillSound = <soundevent:block.anvil.place>;
anthraquinone_fluid.register();

// 2-乙基蒽醌
var ethylanthraquinone_fluid = VanillaFactory.createFluid("ethylanthraquinone_fluid", Color.fromHex("5C4033"));
ethylanthraquinone_fluid.fillSound = <soundevent:block.anvil.place>;
ethylanthraquinone_fluid.register();

// 2-乙基氢蒽醌
var ethylanthraquinone_h_fluid = VanillaFactory.createFluid("ethylanthraquinone_h_fluid", Color.fromHex("5C4033"));
ethylanthraquinone_h_fluid.fillSound = <soundevent:block.anvil.place>;
ethylanthraquinone_h_fluid.register();

// 硝基苯
var nitrobenzene_fluid = VanillaFactory.createFluid("nitrobenzene_fluid", Color.fromHex("2E2E4D"));
nitrobenzene_fluid.fillSound = <soundevent:block.anvil.place>;
nitrobenzene_fluid.register();

// 过氧化氢
var hydrogen_peroxide_fluid = VanillaFactory.createFluid("hydrogen_peroxide_fluid", Color.fromHex("80DFFF"));
hydrogen_peroxide_fluid.fillSound = <soundevent:block.anvil.place>;
hydrogen_peroxide_fluid.register();

// 海晶石溶液
var prismarine_solution_fluid = VanillaFactory.createFluid("prismarine_solution_fluid", Color.fromHex("BEE8F8"));
prismarine_solution_fluid.fillSound = <soundevent:block.anvil.place>;
prismarine_solution_fluid.register();

// 优质海晶石溶液
var prismarine_solution_good_fluid = VanillaFactory.createFluid("prismarine_solution_good_fluid", Color.fromHex("CFF9FF"));
prismarine_solution_good_fluid.fillSound = <soundevent:block.anvil.place>;
prismarine_solution_good_fluid.register();

// 硝基苯海晶石溶液
var nitrobenzene_prismarine_solution_fluid = VanillaFactory.createFluid("nitrobenzene_prismarine_solution_fluid", Color.fromHex("98D1E8"));
nitrobenzene_prismarine_solution_fluid.fillSound = <soundevent:block.anvil.place>;
nitrobenzene_prismarine_solution_fluid.register();

// 镆（Mc）- 人工放射性元素，主色深紫
var moscovium = VanillaFactory.createFluid("moscovium", Color.fromHex("9A2EFE"));
moscovium.fillSound = <soundevent:block.anvil.place>;
moscovium.register();

// 鿬（Ts）- 卤族元素，主色暗青
var tennessine = VanillaFactory.createFluid("tennessine", Color.fromHex("16A596"));
tennessine.fillSound = <soundevent:block.anvil.place>;
tennessine.register();

// 鿫（Og）- 稀有气体，主色亮蓝
var oganesson = VanillaFactory.createFluid("oganesson", Color.fromHex("38B6FF"));
oganesson.fillSound = <soundevent:block.anvil.place>;
oganesson.register();

// 甲胺（有机胺，无色气体，配浅蓝紫）
var methylamine = VanillaFactory.createFluid("methylamine", Color.fromHex("C3B1E1"));
methylamine.fillSound = <soundevent:block.anvil.place>;
methylamine.register();

// 甲基碘（卤代烃，无色液体，配浅黄棕）
var methyliodide_liquids = VanillaFactory.createFluid("methyliodide_liquids", Color.fromHex("E6D5A7"));
methyliodide_liquids.fillSound = <soundevent:block.anvil.place>;
methyliodide_liquids.register();

// 碘（液态碘，紫黑色液体，配深紫黑）
var iodine_liquids = VanillaFactory.createFluid("iodine_liquids", Color.fromHex("2E0B30"));
iodine_liquids.fillSound = <soundevent:block.anvil.place>;
iodine_liquids.register();

// 碘化钾（无色透明液体，配浅白透）
var sodium_iodide = VanillaFactory.createFluid("sodium_iodide", Color.fromHex("8889FA"));
sodium_iodide.fillSound = <soundevent:block.anvil.place>;
sodium_iodide.register();

// 甲醛（醛类，无色气体，配浅灰白）
var formaldehyde = VanillaFactory.createFluid("formaldehyde", Color.fromHex("F0F0F0"));
formaldehyde.fillSound = <soundevent:block.anvil.place>;
formaldehyde.register();

// 硫化氢（无机硫化物，无色气体，配浅黄灰）
var hydrogen_sulfide = VanillaFactory.createFluid("hydrogen_sulfide", Color.fromHex("D9D6C8"));
hydrogen_sulfide.fillSound = <soundevent:block.anvil.place>;
hydrogen_sulfide.register();

// 尿素（酰胺类，白色晶体熔液，配纯白）
var urea_liquids = VanillaFactory.createFluid("urea_liquids", Color.fromHex("DDDDFF"));
urea_liquids.fillSound = <soundevent:block.anvil.place>;
urea_liquids.register();

// 咪唑（杂环化合物，无色晶体熔液，配浅青蓝）
var imidazole = VanillaFactory.createFluid("imidazole", Color.fromHex("A7DDE6"));
imidazole.fillSound = <soundevent:block.anvil.place>;
imidazole.register();

// 吲哚（芳香杂环，无色晶体熔液，配浅紫粉）
var indole_liquids = VanillaFactory.createFluid("indole_liquids", Color.fromHex("E1B1C3"));
indole_liquids.fillSound = <soundevent:block.anvil.place>;
indole_liquids.register();

// 苯甲醛（芳香醛，无色液体，配浅透黄）
var benzaldehyde = VanillaFactory.createFluid("benzaldehyde", Color.fromHex("F5F2E0"));
benzaldehyde.fillSound = <soundevent:block.anvil.place>;
benzaldehyde.register();

// 虚素取代缬氨酸酶
var nv_valinase = VanillaFactory.createFluid("nv_valinase", Color.fromHex("6A9CF7"));
nv_valinase.fillSound = <soundevent:block.anvil.place>;
nv_valinase.register();

// 虚素取代亮氨酸酶
var nv_leucinase = VanillaFactory.createFluid("nv_leucinase", Color.fromHex("8A5CAA"));
nv_leucinase.fillSound = <soundevent:block.anvil.place>;
nv_leucinase.register();

// 虚素取代丙氨酸酶
var nv_alaninase = VanillaFactory.createFluid("nv_alaninase", Color.fromHex("8A44F7"));
nv_alaninase.fillSound = <soundevent:block.anvil.place>;
nv_alaninase.register();

// 乙醛（醛类，无色易挥发液体，配浅黄透色）
var acetaldehyde = VanillaFactory.createFluid("acetaldehyde", Color.fromHex("F8E9A1"));
acetaldehyde.fillSound = <soundevent:block.anvil.place>;
acetaldehyde.register();

// 虚素取代谷氨酸酶
var nv_glutamate = VanillaFactory.createFluid("nv_glutamate", Color.fromHex("8A5CF7"));
nv_glutamate.fillSound = <soundevent:block.anvil.place>;
nv_glutamate.register();

// 虚素取代脯氨酸酶
var nv_prolinase = VanillaFactory.createFluid("nv_prolinase", Color.fromHex("775CF7"));
nv_prolinase.fillSound = <soundevent:block.anvil.place>;
nv_prolinase.register();

// 虚素取代胱氨酸酶
var nv_caspases = VanillaFactory.createFluid("nv_caspases", Color.fromHex("993CF7"));
nv_caspases.fillSound = <soundevent:block.anvil.place>;
nv_caspases.register();

// 三甲胺
var trimethylamine = VanillaFactory.createFluid("trimethylamine", Color.fromHex("7048E8"));
trimethylamine.fillSound = <soundevent:block.anvil.place>;
trimethylamine.register();

// 苯乙醛
var phenylacetaldehyde = VanillaFactory.createFluid("phenylacetaldehyde", Color.fromHex("4895EF"));
phenylacetaldehyde.fillSound = <soundevent:block.anvil.place>;
phenylacetaldehyde.register();

// 乙醛酸（醛酸类，浅湖蓝调，贴合液态属性）
var glyoxylic_acid = VanillaFactory.createFluid("glyoxylic_acid", Color.fromHex("5CCBFF"));
glyoxylic_acid.fillSound = <soundevent:block.anvil.place>;
glyoxylic_acid.register();

// 甘氨酸氧化酶（酶类，科技浅紫调，与Nv系列酶视觉统一）
var glycine_oxidase = VanillaFactory.createFluid("glycine_oxidase", Color.fromHex("9370DB"));
glycine_oxidase.fillSound = <soundevent:block.anvil.place>;
glycine_oxidase.register();

// 二氨基乙酮（胺酮类，深海蓝调，高辨识度）
var diaminoacetone = VanillaFactory.createFluid("diaminoacetone", Color.fromHex("1E6091"));
diaminoacetone.fillSound = <soundevent:block.anvil.place>;
diaminoacetone.register();

// 氯化铝（无机盐熔液，浅青灰调，贴合晶体熔液特征）
var aluminium_chloride = VanillaFactory.createFluid("aluminium_chloride", Color.fromHex("B4F0F0"));
aluminium_chloride.fillSound = <soundevent:block.anvil.place>;
aluminium_chloride.register();

// 絮凝净水
var coagulated_purified_water = VanillaFactory.createFluid("coagulated_purified_water", Color.fromHex("E0F7FA"));
coagulated_purified_water.fillSound = <soundevent:block.anvil.place>;
coagulated_purified_water.register();

// 钪（金属类，高辨识度复杂配色）
var scandium_liquids = VanillaFactory.createFluid("scandium_liquids", Color.fromHex("AADDEE"));
scandium_liquids.fillSound = <soundevent:block.anvil.place>;
scandium_liquids.register();

// 聚苯并咪唑 PBI
var pbi_liquids = VanillaFactory.createFluid("pbi_liquids", Color.fromHex("2C2C2C"));
pbi_liquids.fillSound = <soundevent:block.anvil.place>;
pbi_liquids.register();

// 邻二甲苯（指定 ARMY GREEN 军绿色）
var o_xylene = VanillaFactory.createFluid("o_xylene", Color.fromHex("4B5320"));
o_xylene.fillSound = <soundevent:block.anvil.place>;
o_xylene.register();

// 邻苯二甲酸
var phthalic_acid = VanillaFactory.createFluid("phthalic_acid", Color.fromHex("F0925F"));
phthalic_acid.fillSound = <soundevent:block.anvil.place>;
phthalic_acid.register();

// 2-硝基氯苯
var l2_nitrochlorobenzene = VanillaFactory.createFluid("l2_nitrochlorobenzene", Color.fromHex("FFD700"));
l2_nitrochlorobenzene.fillSound = <soundevent:block.anvil.place>;
l2_nitrochlorobenzene.register();

// 3,3'-二氯联苯胺
var l3_3_dichlorobenzidine = VanillaFactory.createFluid("l3_3_dichlorobenzidine", Color.fromHex("D8BF78"));
l3_3_dichlorobenzidine.fillSound = <soundevent:block.anvil.place>;
l3_3_dichlorobenzidine.register();

// 3,3'-二氨基联苯胺
var l3_3_diaminobenzidine = VanillaFactory.createFluid("l3_3_diaminobenzidine", Color.fromHex("E696F0"));
l3_3_diaminobenzidine.fillSound = <soundevent:block.anvil.place>;
l3_3_diaminobenzidine.register();

// 氯苯
var chlorobenzene_liquids = VanillaFactory.createFluid("chlorobenzene_liquids", Color.fromHex("AADCAA"));
chlorobenzene_liquids.fillSound = <soundevent:block.anvil.place>;
chlorobenzene_liquids.register();

// 间苯二甲酸二苯酯
var diphenyl_isophthalate = VanillaFactory.createFluid("diphenyl_isophthalate", Color.fromHex("95F5DC"));
diphenyl_isophthalate.fillSound = <soundevent:block.anvil.place>;
diphenyl_isophthalate.register();

// 重铬酸钾
var potassium_dichromate = VanillaFactory.createFluid("potassium_dichromate", Color.fromHex("FF4500"));
potassium_dichromate.fillSound = <soundevent:block.anvil.place>;
potassium_dichromate.register();

// 铬酸钠
var sodium_chromate = VanillaFactory.createFluid("sodium_chromate", Color.fromHex("FFF19D"));
sodium_chromate.fillSound = <soundevent:block.anvil.place>;
sodium_chromate.register();

// 三氧化二铬浆
var chromium_oxide_slurry = VanillaFactory.createFluid("chromium_oxide_slurry", Color.fromHex("708090"));
chromium_oxide_slurry.fillSound = <soundevent:block.anvil.place>;
chromium_oxide_slurry.register();

// 辉钼矿浆
var molybdenum_concentrate_slurry = VanillaFactory.createFluid("molybdenum_concentrate_slurry", Color.fromHex("4A2C5C"));
molybdenum_concentrate_slurry.fillSound = <soundevent:block.anvil.place>;
molybdenum_concentrate_slurry.density = 1300;
molybdenum_concentrate_slurry.register();

// 粗三氧化钼浆
var crude_molybdenum_trioxide_slurry = VanillaFactory.createFluid("crude_molybdenum_trioxide_slurry", Color.fromHex("C76F31"));
crude_molybdenum_trioxide_slurry.fillSound = <soundevent:block.anvil.place>;
crude_molybdenum_trioxide_slurry.density = 1350;
crude_molybdenum_trioxide_slurry.register();

// 钼酸铵
var ammonium_molybdate = VanillaFactory.createFluid("ammonium_molybdate", Color.fromHex("25A5C1"));
ammonium_molybdate.fillSound = <soundevent:block.anvil.place>;
ammonium_molybdate.density = 1250;
ammonium_molybdate.register();

// 高纯三氧化钼
var high_purity_molybdenum_trioxide = VanillaFactory.createFluid("high_purity_molybdenum_trioxide", Color.fromHex("723881"));
high_purity_molybdenum_trioxide.fillSound = <soundevent:block.anvil.place>;
high_purity_molybdenum_trioxide.density = 1400;
high_purity_molybdenum_trioxide.register();

// 钼流体
var molybdenum_liquids = VanillaFactory.createFluid("molybdenum_liquids", Color.fromHex("D49E00"));
molybdenum_liquids.fillSound = <soundevent:block.anvil.place>;
molybdenum_liquids.density = 1500;
molybdenum_liquids.register();

// 硫酸氧钒
var vanadyl_sulfate = VanillaFactory.createFluid("vanadyl_sulfate", Color.fromHex("1E90FF"));
vanadyl_sulfate.fillSound = <soundevent:block.anvil.place>;
vanadyl_sulfate.density = 1300;
vanadyl_sulfate.register();

// 中性硫酸氧钒
var neutral_vanadyl_sulfate = VanillaFactory.createFluid("neutral_vanadyl_sulfate", Color.fromHex("FF6347"));
neutral_vanadyl_sulfate.fillSound = <soundevent:block.anvil.place>;
neutral_vanadyl_sulfate.density = 1320;
neutral_vanadyl_sulfate.register();

// 偏钒酸氨
var ammonium_metavanadate = VanillaFactory.createFluid("ammonium_metavanadate", Color.fromHex("32CD32"));
ammonium_metavanadate.fillSound = <soundevent:block.anvil.place>;
ammonium_metavanadate.density = 1280;
ammonium_metavanadate.register();

// 五氧化二钒
var vanadium_pentoxide = VanillaFactory.createFluid("vanadium_pentoxide", Color.fromHex("9932CC"));
vanadium_pentoxide.fillSound = <soundevent:block.anvil.place>;
vanadium_pentoxide.density = 1400;
vanadium_pentoxide.register();

// 钒流体
var vanadium_liquids = VanillaFactory.createFluid("vanadium_liquids", Color.fromHex("FF8C00"));
vanadium_liquids.fillSound = <soundevent:block.anvil.place>;
vanadium_liquids.density = 1500;
vanadium_liquids.register();

// 氯化钾
var potassium_chloride = VanillaFactory.createFluid("potassium_chloride", Color.fromHex("32CD32"));
potassium_chloride.fillSound = <soundevent:block.anvil.place>;
potassium_chloride.register();

// 酸性镀锌液
var acidic_zinc_plating_bath = VanillaFactory.createFluid("acidic_zinc_plating_bath", Color.fromHex("00BFFF"));
acidic_zinc_plating_bath.fillSound = <soundevent:block.anvil.place>;
acidic_zinc_plating_bath.register();

// 氯化锌
var zinc_chloride = VanillaFactory.createFluid("zinc_chloride", Color.fromHex("87CEEB"));
zinc_chloride.fillSound = <soundevent:block.anvil.place>;
zinc_chloride.register();

//
var saponified_soap_base = VanillaFactory.createFluid("saponified_soap_base", Color.fromHex("F5D76E"));
saponified_soap_base.fillSound = <soundevent:block.anvil.place>;
saponified_soap_base.density = 1800;
saponified_soap_base.register();

//
var crude_fatty_acid = VanillaFactory.createFluid("crude_fatty_acid", Color.fromHex("B86A00"));
crude_fatty_acid.fillSound = <soundevent:block.anvil.place>;
crude_fatty_acid.density = 1100;
crude_fatty_acid.register();

//
var polyamide_intermediate = VanillaFactory.createFluid("polyamide_intermediate", Color.fromHex("6A00D6"));
polyamide_intermediate.fillSound = <soundevent:block.anvil.place>;
polyamide_intermediate.density = 950;
polyamide_intermediate.register();

//
var epoxy_curing_agent = VanillaFactory.createFluid("epoxy_curing_agent", Color.fromHex("FF0088"));
epoxy_curing_agent.fillSound = <soundevent:block.anvil.place>;
epoxy_curing_agent.density = 1050;
epoxy_curing_agent.register();

//
var semi_cured_epoxy_resin = VanillaFactory.createFluid("semi_cured_epoxy_resin", Color.fromHex("FFAA22"));
semi_cured_epoxy_resin.fillSound = <soundevent:block.anvil.place>;
semi_cured_epoxy_resin.density = 1400;
semi_cured_epoxy_resin.register();