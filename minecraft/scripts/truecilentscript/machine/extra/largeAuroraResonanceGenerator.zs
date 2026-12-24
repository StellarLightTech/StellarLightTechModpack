import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

var basicTimeL = 10 * 20;

//<liquid:auroral_fluid> 极光之霞

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorBasic0", "largeAuroraResonanceGenerator", basicTimeL * 4, 10)
    .addItemInput(<minecraft:redstone>*1)
    .addItemInput(<enderio:item_material:75>*1).setChance(0.05)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(300000)
    .setTime(0, 22500)
	.build();

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorBasic1", "largeAuroraResonanceGenerator", basicTimeL * 4, 10)
    .addItemInput(<minecraft:redstone>*1)
    .addItemInput(<enderio:item_material:75>*1).setChance(0.05)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(3000000)
    .setTime(22500, 24000)
	.build();

//<thermalfoundation:material:1024> 催化剂：炽焱

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorBasic2", "largeAuroraResonanceGenerator", basicTimeL * 2, 30)
    .addItemInput(<thermalfoundation:material:1024>*1)
    .addItemInput(<enderio:item_material:75>*2).setChance(0.05)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(600000)
    .setTime(0, 22500)
	.build();

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorBasic3", "largeAuroraResonanceGenerator", basicTimeL * 2, 30)
    .addItemInput(<thermalfoundation:material:1024>*1)
    .addItemInput(<enderio:item_material:75>*2).setChance(0.05)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(6000000)
    .setTime(22500, 24000)
	.build();

//<thermalfoundation:material:1024> 催化剂：凛冰

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorBasic4", "largeAuroraResonanceGenerator", basicTimeL * 6, 20)
    .addItemInput(<thermalfoundation:material:1025>*1)
    .addItemInput(<enderio:item_material:75>*1).setChance(0.05)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(200000)
    .setTime(0, 22500)
	.build();

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorBasic5", "largeAuroraResonanceGenerator", basicTimeL * 6, 20)
    .addItemInput(<thermalfoundation:material:1025>*1)
    .addItemInput(<enderio:item_material:75>*1).setChance(0.05)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(2000000)
    .setTime(22500, 24000)
	.build();



//进阶
//<liquid:auroral_fluid> 极光之霞

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorAdvanced0", "largeAuroraResonanceGenerator", basicTimeL, 1)
    .addItemInput(<minecraft:redstone>*1)
    .addItemInput(<contenttweaker:unstable_aurora_crystal>*1).setChance(0.001)
    .addItemInput(<enderio:item_material:75>*1).setChance(0.1)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(1320000)
    .setTime(0, 22500)
	.build();

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorAdvanced1", "largeAuroraResonanceGenerator", basicTimeL, 1)
    .addItemInput(<minecraft:redstone>*1)
    .addItemInput(<contenttweaker:unstable_aurora_crystal>*1).setChance(0.001)
    .addItemInput(<enderio:item_material:75>*1).setChance(0.1)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(13200000)
    .setTime(22500, 24000)
	.build();

//<thermalfoundation:material:1024> 催化剂：炽焱

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorAdvanced2", "largeAuroraResonanceGenerator", basicTimeL / 2, 3)
    .addItemInput(<contenttweaker:unstable_aurora_crystal>*1).setChance(0.001)
    .addItemInput(<thermalfoundation:material:1024>*1)
    .addItemInput(<enderio:item_material:75>*2).setChance(0.1)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(2640000)
    .setTime(0, 22500)
	.build();

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorAdvanced3", "largeAuroraResonanceGenerator", basicTimeL / 2, 3)
    .addItemInput(<contenttweaker:unstable_aurora_crystal>*1).setChance(0.001)
    .addItemInput(<thermalfoundation:material:1024>*1)
    .addItemInput(<enderio:item_material:75>*2).setChance(0.1)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(26400000)
    .setTime(22500, 24000)
	.build();

//<thermalfoundation:material:1024> 催化剂：凛冰

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorAdvanced4", "largeAuroraResonanceGenerator", basicTimeL * 3 / 2, 2)
    .addItemInput(<contenttweaker:unstable_aurora_crystal>*1).setChance(0.001)
    .addItemInput(<thermalfoundation:material:1025>*1)
    .addItemInput(<enderio:item_material:75>*1).setChance(0.1)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(660000)
    .setTime(0, 22500)
	.build();

RecipeBuilder.newBuilder("largeAuroraResonanceGeneratorAdvanced5", "largeAuroraResonanceGenerator", basicTimeL * 3 / 2, 2)
    .addItemInput(<contenttweaker:unstable_aurora_crystal>*1).setChance(0.001)
    .addItemInput(<thermalfoundation:material:1025>*1)
    .addItemInput(<enderio:item_material:75>*1).setChance(0.1)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemOutput(<avaritia:resource:2>*1)
    .addFluidOutput(<liquid:nitrogen_fluid>*1).setChance(0.5)
	.addEnergyPerTickOutput(6600000)
    .setTime(22500, 24000)
	.build();