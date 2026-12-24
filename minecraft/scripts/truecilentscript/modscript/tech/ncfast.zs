import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

// ============================================================
// Remove original recipes (removeRecipeWithInput by input)
// ============================================================
mods.nuclearcraft.dissolver.removeRecipeWithInput([<ore:dustBoronNitride>, <liquid:water>]);
mods.nuclearcraft.dissolver.removeRecipeWithInput([<ore:dustFluorite>, <liquid:water>]);
mods.nuclearcraft.dissolver.removeRecipeWithInput([<ore:dustCalciumSulfate>, <liquid:water>]);
mods.nuclearcraft.dissolver.removeRecipeWithInput([<ore:dustSodiumFluoride>, <liquid:water>]);
mods.nuclearcraft.dissolver.removeRecipeWithInput([<ore:dustPotassiumFluoride>, <liquid:water>]);
mods.nuclearcraft.dissolver.removeRecipeWithInput([<ore:dustSodiumHydroxide>, <liquid:water>]);
mods.nuclearcraft.dissolver.removeRecipeWithInput([<ore:dustPotassiumHydroxide>, <liquid:water>]);
mods.nuclearcraft.dissolver.removeRecipeWithInput([<ore:dustBorax>, <liquid:water>]);
mods.nuclearcraft.dissolver.removeRecipeWithInput([<nuclearcraft:glowing_mushroom>, <liquid:ethanol>]);
mods.nuclearcraft.crystallizer.removeRecipeWithInput([<liquid:boron_nitride_solution>]);
mods.nuclearcraft.crystallizer.removeRecipeWithInput([<liquid:fluorite_water>]);
mods.nuclearcraft.crystallizer.removeRecipeWithInput([<liquid:calcium_sulfate_solution>]);
mods.nuclearcraft.crystallizer.removeRecipeWithInput([<liquid:sodium_fluoride_solution>]);
mods.nuclearcraft.crystallizer.removeRecipeWithInput([<liquid:potassium_fluoride_solution>]);
mods.nuclearcraft.crystallizer.removeRecipeWithInput([<liquid:sodium_hydroxide_solution>]);
mods.nuclearcraft.crystallizer.removeRecipeWithInput([<liquid:potassium_hydroxide_solution>]);
mods.nuclearcraft.crystallizer.removeRecipeWithInput([<liquid:borax_solution>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:ingotThorium>, <liquid:oxygen>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:ingotUranium>, <liquid:oxygen>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:ingotManganese>, <liquid:oxygen>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:ingotManganeseOxide>, <liquid:oxygen>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:dustThorium>, <liquid:oxygen>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:dustUranium>, <liquid:oxygen>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:dustManganese>, <liquid:oxygen>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:dustManganeseOxide>, <liquid:oxygen>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<minecraft:ice>, <liquid:liquidhelium>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<minecraft:packed_ice>, <liquid:liquidhelium>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:plankWood>, <liquid:creosote>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:ingotElectrum>, <liquid:redstone>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:dustElectrum>, <liquid:redstone>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:ingotShibuichi>, <liquid:redstone>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:dustShibuichi>, <liquid:redstone>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:ingotTinSilver>, <liquid:glowstone>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:dustTinSilver>, <liquid:glowstone>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:ingotLeadPlatinum>, <liquid:ender>]);
mods.nuclearcraft.infuser.removeRecipeWithInput([<ore:dustLeadPlatinum>, <liquid:ender>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustSulfur>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:sulfur>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustSodiumHydroxide>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:naoh>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustPotassiumHydroxide>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:koh>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustArsenic>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:arsenic>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:gemBoronArsenide>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:bas>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<nuclearcraft:ground_cocoa_nibs>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:chocolate_liquor>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotCocoaButter>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:cocoa_butter>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotUnsweetenedChocolate>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:unsweetened_chocolate>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotDarkChocolate>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:dark_chocolate>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotChocolate>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:milk_chocolate>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<minecraft:sugar>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:sugar>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<nuclearcraft:gelatin>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:gelatin>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotMarshmallow>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:marshmallow>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustRedstone>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:redstone>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotRedstone>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockRedstone>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustGlowstone>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:glowstone>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<minecraft:glowstone>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<minecraft:ender_pearl>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:ender>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustEnder>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustPyrotheum>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:pyrotheum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustCryotheum>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:cryotheum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustAerotheum>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:aerotheum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustPetrotheum>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:petrotheum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:coal>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:coal>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustCoal>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotGraphite>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustGraphite>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockCoal>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockGraphite>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:itemSalt>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:brine>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustSalt>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<minecraft:ice>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:water>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<minecraft:packed_ice>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockQuartz>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:quartz>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockLapis>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:lapis>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockDiamond>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:diamond>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockEmerald>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:emerald>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:oreBoron10>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:boron10>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotBoron10>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustBoron10>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:nuggetBoron10>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:tinyDustBoron10>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockBoron10>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:oreBoron11>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:boron11>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotBoron11>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustBoron11>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:nuggetBoron11>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:tinyDustBoron11>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockBoron11>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:oreLithium6>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:lithium6>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotLithium6>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustLithium6>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:nuggetLithium6>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:tinyDustLithium6>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockLithium6>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:oreLithium7>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:lithium7>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotLithium7>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustLithium7>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:nuggetLithium7>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:tinyDustLithium7>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockLithium7>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:oreHardCarbon>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:hard_carbon>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotHardCarbon>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustHardCarbon>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:nuggetHardCarbon>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:tinyDustHardCarbon>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockHardCarbon>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:oreManganeseDioxide>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:manganese_dioxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotManganeseDioxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustManganeseDioxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:nuggetManganeseDioxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:tinyDustManganeseDioxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockManganeseDioxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:oreAlugentum>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:alugentum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotAlugentum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustAlugentum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:nuggetAlugentum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:tinyDustAlugentum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockAlugentum>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:oreThoriumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:thorium>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotThoriumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustThoriumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:nuggetThoriumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:tinyDustThoriumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockThoriumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:oreUraniumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithOutput([<liquid:uranium>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:ingotUraniumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:dustUraniumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:nuggetUraniumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:tinyDustUraniumOxide>]);
mods.nuclearcraft.melter.removeRecipeWithInput([<ore:blockUraniumOxide>]);

// NuclearCraft 快速化配方脚本
// 机器类型: dissolver(溶解器), crystallizer(结晶器), infuser(注入器), melter(熔化器)
// 尾部参数按照nc.zs格式: dissolver(20,0,输出量), crystallizer(20,50,6), infuser(80,80,0), melter(输出量,0,0)

// ============================================================
// dissolver 溶解器 (1物品输入, 1流体输入, 0物品输出, 1流体输出)
// 格式: mods.nuclearcraft.dissolver.addRecipe([物品输入*数量, 流体输入*输入量, 流体输出*输出量, 时间, 功率, 辐射]);
// ============================================================

// 溶解器 - 基础溶液配方
mods.nuclearcraft.dissolver.addRecipe([<ore:dustBoronNitride>, <liquid:water> * 1000, <liquid:boron_nitride_solution> * 666, 20, 0, 666]);
mods.nuclearcraft.dissolver.addRecipe([<ore:dustFluorite>, <liquid:water> * 1000, <liquid:fluorite_water> * 666, 20, 0, 666]);
mods.nuclearcraft.dissolver.addRecipe([<ore:dustCalciumSulfate>, <liquid:water> * 1000, <liquid:calcium_sulfate_solution> * 666, 20, 0, 666]);
mods.nuclearcraft.dissolver.addRecipe([<ore:dustSodiumFluoride>, <liquid:water> * 1000, <liquid:sodium_fluoride_solution> * 666, 20, 0, 666]);
mods.nuclearcraft.dissolver.addRecipe([<ore:dustPotassiumFluoride>, <liquid:water> * 1000, <liquid:potassium_fluoride_solution> * 666, 20, 0, 666]);
mods.nuclearcraft.dissolver.addRecipe([<ore:dustSodiumHydroxide>, <liquid:water> * 1000, <liquid:sodium_hydroxide_solution> * 666, 20, 0, 666]);
mods.nuclearcraft.dissolver.addRecipe([<ore:dustPotassiumHydroxide>, <liquid:water> * 1000, <liquid:potassium_hydroxide_solution> * 666, 20, 0, 666]);
mods.nuclearcraft.dissolver.addRecipe([<ore:dustBorax>, <liquid:water> * 1000, <liquid:borax_solution> * 666, 20, 0, 666]);

// 溶解器 - 特殊配方
mods.nuclearcraft.dissolver.addRecipe([<nuclearcraft:glowing_mushroom> * 3, <liquid:ethanol> * 250, <liquid:radaway> * 250, 20, 0, 250]);


// ============================================================
// crystallizer 结晶器 (0物品输入, 1流体输入, 1物品输出, 0流体输出)
// 格式: mods.nuclearcraft.crystallizer.addRecipe([流体输入*输入量, 物品输出*数量, 时间, 功率, 辐射]);
// ============================================================

mods.nuclearcraft.crystallizer.addRecipe([<liquid:boron_nitride_solution> * 666, <ore:dustBoronNitride>, 20, 50, 6]);
mods.nuclearcraft.crystallizer.addRecipe([<liquid:fluorite_water> * 666, <ore:dustFluorite>, 20, 50, 6]);
mods.nuclearcraft.crystallizer.addRecipe([<liquid:calcium_sulfate_solution> * 666, <ore:dustCalciumSulfate>, 20, 50, 6]);
mods.nuclearcraft.crystallizer.addRecipe([<liquid:sodium_fluoride_solution> * 666, <ore:dustSodiumFluoride>, 20, 50, 6]);
mods.nuclearcraft.crystallizer.addRecipe([<liquid:potassium_fluoride_solution> * 666, <ore:dustPotassiumFluoride>, 20, 50, 6]);
mods.nuclearcraft.crystallizer.addRecipe([<liquid:sodium_hydroxide_solution> * 666, <ore:dustSodiumHydroxide>, 20, 50, 6]);
mods.nuclearcraft.crystallizer.addRecipe([<liquid:potassium_hydroxide_solution> * 666, <ore:dustPotassiumHydroxide>, 20, 50, 6]);
mods.nuclearcraft.crystallizer.addRecipe([<liquid:borax_solution> * 666, <ore:dustBorax>, 20, 50, 6]);


// ============================================================
// infuser 注入器 (1物品输入, 1流体输入, 1物品输出, 0流体输出)
// 格式: mods.nuclearcraft.infuser.addRecipe([物品输入*数量, 流体输入*输入量, 物品输出*数量, 时间, 功率, 辐射]);
// ============================================================

// 注入器 - 氧化配方(基础)
mods.nuclearcraft.infuser.addRecipe([<ore:ingotThorium>, <liquid:oxygen> * 1000, <ore:ingotThoriumOxide>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:ingotUranium>, <liquid:oxygen> * 1000, <ore:ingotUraniumOxide>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:ingotManganese>, <liquid:oxygen> * 1000, <ore:ingotManganeseOxide>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:ingotManganeseOxide>, <liquid:oxygen> * 1000, <ore:ingotManganeseDioxide>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:dustThorium>, <liquid:oxygen> * 1000, <ore:dustThoriumOxide>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:dustUranium>, <liquid:oxygen> * 1000, <ore:dustUraniumOxide>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:dustManganese>, <liquid:oxygen> * 1000, <ore:dustManganeseOxide>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:dustManganeseOxide>, <liquid:oxygen> * 1000, <ore:dustManganeseDioxide>, 80, 80, 0]);

// 注入器 - 特殊配方
// 冰+液氦→NC冰
mods.nuclearcraft.infuser.addRecipe([<minecraft:ice>, <liquid:liquidhelium> * 50, <nuclearcraft:block_ice>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<minecraft:packed_ice>, <liquid:liquidhelium> * 50, <nuclearcraft:block_ice>, 80, 80, 0]);


// 木板+杂酚油→IE处理木(需IE)
mods.nuclearcraft.infuser.addRecipe([<ore:plankWood>, <liquid:creosote> * 100, <immersiveengineering:treated_wood>, 80, 80, 0]);

// 热力基金会合金注入配方
mods.nuclearcraft.infuser.addRecipe([<ore:ingotElectrum>, <liquid:redstone> * 200, <ore:ingotElectrumFlux>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:dustElectrum>, <liquid:redstone> * 200, <ore:dustElectrumFlux>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:ingotShibuichi>, <liquid:redstone> * 250, <ore:ingotSignalum>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:dustShibuichi>, <liquid:redstone> * 250, <ore:dustSignalum>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:ingotTinSilver>, <liquid:glowstone> * 250, <ore:ingotLumium>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:dustTinSilver>, <liquid:glowstone> * 250, <ore:dustLumium>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:ingotLeadPlatinum>, <liquid:ender> * 250, <ore:ingotEnderium>, 80, 80, 0]);
mods.nuclearcraft.infuser.addRecipe([<ore:dustLeadPlatinum>, <liquid:ender> * 250, <ore:dustEnderium>, 80, 80, 0]);


// ============================================================
// melter 熔化器 (1物品输入, 0流体输入, 0物品输出, 1流体输出)
// 格式: mods.nuclearcraft.melter.addRecipe([物品输入*数量, 流体输出*输出量, 时间, 功率, 辐射]);
// ============================================================

// 熔化器 - 基础粉末/宝石→流体
mods.nuclearcraft.melter.addRecipe([<ore:dustSulfur>, <liquid:sulfur> * 666, 666, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustSodiumHydroxide>, <liquid:naoh> * 666, 666, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustPotassiumHydroxide>, <liquid:koh> * 666, 666, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustArsenic>, <liquid:arsenic> * 666, 666, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:gemBoronArsenide>, <liquid:bas> * 666, 666, 0, 0]);

// 熔化器 - 巧克力系列
mods.nuclearcraft.melter.addRecipe([<nuclearcraft:ground_cocoa_nibs>, <liquid:chocolate_liquor> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotCocoaButter>, <liquid:cocoa_butter> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotUnsweetenedChocolate>, <liquid:unsweetened_chocolate> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotDarkChocolate>, <liquid:dark_chocolate> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotChocolate>, <liquid:milk_chocolate> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<minecraft:sugar>, <liquid:sugar> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<nuclearcraft:gelatin>, <liquid:gelatin> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotMarshmallow>, <liquid:marshmallow> * 144, 144, 0, 0]);

// 熔化器 - 红石
mods.nuclearcraft.melter.addRecipe([<ore:dustRedstone>, <liquid:redstone> * 100, 100, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotRedstone>, <liquid:redstone> * 100, 100, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockRedstone>, <liquid:redstone> * 900, 900, 0, 0]);

// 熔化器 - 荧石
mods.nuclearcraft.melter.addRecipe([<ore:dustGlowstone>, <liquid:glowstone> * 250, 250, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<minecraft:glowstone>, <liquid:glowstone> * 1000, 1000, 0, 0]);

// 熔化器 - 末影
mods.nuclearcraft.melter.addRecipe([<minecraft:ender_pearl>, <liquid:ender> * 250, 250, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustEnder>, <liquid:ender> * 250, 250, 0, 0]);

// 熔化器 - 热力基金会粉末→流体
mods.nuclearcraft.melter.addRecipe([<ore:dustPyrotheum>, <liquid:pyrotheum> * 250, 250, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustCryotheum>, <liquid:cryotheum> * 250, 250, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustAerotheum>, <liquid:aerotheum> * 250, 250, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustPetrotheum>, <liquid:petrotheum> * 250, 250, 0, 0]);

// 熔化器 - 煤/石墨
mods.nuclearcraft.melter.addRecipe([<ore:coal>, <liquid:coal> * 100, 100, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustCoal>, <liquid:coal> * 100, 100, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotGraphite>, <liquid:coal> * 100, 100, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustGraphite>, <liquid:coal> * 100, 100, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockCoal>, <liquid:coal> * 900, 900, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockGraphite>, <liquid:coal> * 900, 900, 0, 0]);

// 熔化器 - 盐
mods.nuclearcraft.melter.addRecipe([<ore:itemSalt>, <liquid:brine> * 15, 15, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustSalt>, <liquid:brine> * 15, 15, 0, 0]);

// 熔化器 - 冰→水
mods.nuclearcraft.melter.addRecipe([<minecraft:ice>, <liquid:water> * 1000, 1000, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<minecraft:packed_ice>, <liquid:water> * 1000, 1000, 0, 0]);

// 熔化器 - 矿物方块→大量流体
mods.nuclearcraft.melter.addRecipe([<ore:blockQuartz>, <liquid:quartz> * 2664, 2664, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockLapis>, <liquid:lapis> * 5994, 5994, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockDiamond>, <liquid:diamond> * 5994, 5994, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockEmerald>, <liquid:emerald> * 5994, 5994, 0, 0]);

// 熔化器 - NC同位素锭→流体 (每种: ore→360mb, ingot/dust→144mb, nugget/tinyDust→16mb, block→1296mb)
// boron10
mods.nuclearcraft.melter.addRecipe([<ore:oreBoron10>, <liquid:boron10> * 360, 360, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotBoron10>, <liquid:boron10> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustBoron10>, <liquid:boron10> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:nuggetBoron10>, <liquid:boron10> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:tinyDustBoron10>, <liquid:boron10> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockBoron10>, <liquid:boron10> * 1296, 1296, 0, 0]);

// boron11
mods.nuclearcraft.melter.addRecipe([<ore:oreBoron11>, <liquid:boron11> * 360, 360, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotBoron11>, <liquid:boron11> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustBoron11>, <liquid:boron11> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:nuggetBoron11>, <liquid:boron11> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:tinyDustBoron11>, <liquid:boron11> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockBoron11>, <liquid:boron11> * 1296, 1296, 0, 0]);

// lithium6
mods.nuclearcraft.melter.addRecipe([<ore:oreLithium6>, <liquid:lithium6> * 360, 360, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotLithium6>, <liquid:lithium6> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustLithium6>, <liquid:lithium6> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:nuggetLithium6>, <liquid:lithium6> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:tinyDustLithium6>, <liquid:lithium6> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockLithium6>, <liquid:lithium6> * 1296, 1296, 0, 0]);

// lithium7
mods.nuclearcraft.melter.addRecipe([<ore:oreLithium7>, <liquid:lithium7> * 360, 360, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotLithium7>, <liquid:lithium7> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustLithium7>, <liquid:lithium7> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:nuggetLithium7>, <liquid:lithium7> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:tinyDustLithium7>, <liquid:lithium7> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockLithium7>, <liquid:lithium7> * 1296, 1296, 0, 0]);

// hardCarbon (fluid: hard_carbon)
mods.nuclearcraft.melter.addRecipe([<ore:oreHardCarbon>, <liquid:hard_carbon> * 360, 360, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotHardCarbon>, <liquid:hard_carbon> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustHardCarbon>, <liquid:hard_carbon> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:nuggetHardCarbon>, <liquid:hard_carbon> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:tinyDustHardCarbon>, <liquid:hard_carbon> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockHardCarbon>, <liquid:hard_carbon> * 1296, 1296, 0, 0]);

// manganeseDioxide (fluid: manganese_dioxide)
mods.nuclearcraft.melter.addRecipe([<ore:oreManganeseDioxide>, <liquid:manganese_dioxide> * 360, 360, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotManganeseDioxide>, <liquid:manganese_dioxide> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustManganeseDioxide>, <liquid:manganese_dioxide> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:nuggetManganeseDioxide>, <liquid:manganese_dioxide> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:tinyDustManganeseDioxide>, <liquid:manganese_dioxide> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockManganeseDioxide>, <liquid:manganese_dioxide> * 1296, 1296, 0, 0]);

// alugentum
mods.nuclearcraft.melter.addRecipe([<ore:oreAlugentum>, <liquid:alugentum> * 360, 360, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotAlugentum>, <liquid:alugentum> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustAlugentum>, <liquid:alugentum> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:nuggetAlugentum>, <liquid:alugentum> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:tinyDustAlugentum>, <liquid:alugentum> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockAlugentum>, <liquid:alugentum> * 1296, 1296, 0, 0]);


// 熔化器 - 氧化物锭→流体 (thoriumOxide→thorium, uraniumOxide→uranium)
// thoriumOxide (fluid: thorium)
mods.nuclearcraft.melter.addRecipe([<ore:oreThoriumOxide>, <liquid:thorium> * 360, 360, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotThoriumOxide>, <liquid:thorium> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustThoriumOxide>, <liquid:thorium> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:nuggetThoriumOxide>, <liquid:thorium> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:tinyDustThoriumOxide>, <liquid:thorium> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockThoriumOxide>, <liquid:thorium> * 1296, 1296, 0, 0]);

// uraniumOxide (fluid: uranium)
mods.nuclearcraft.melter.addRecipe([<ore:oreUraniumOxide>, <liquid:uranium> * 360, 360, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:ingotUraniumOxide>, <liquid:uranium> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:dustUraniumOxide>, <liquid:uranium> * 144, 144, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:nuggetUraniumOxide>, <liquid:uranium> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:tinyDustUraniumOxide>, <liquid:uranium> * 16, 16, 0, 0]);
mods.nuclearcraft.melter.addRecipe([<ore:blockUraniumOxide>, <liquid:uranium> * 1296, 1296, 0, 0]);

// ============================================================


// ============================================================



