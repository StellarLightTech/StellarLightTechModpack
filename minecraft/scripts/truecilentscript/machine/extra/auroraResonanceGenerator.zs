import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

var basicTime = 20 * 120;

//<liquid:auroral_fluid> 极光之霞

RecipeBuilder.newBuilder("auroraResonanceGeneratorBasic0", "auroraResonanceGenerator", basicTime, 1)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemInput(<minecraft:redstone>*1)
    .addItemOutput(<avaritia:resource:2>*2)
	.addEnergyPerTickOutput(75000)
    .setTime(0, 22500)
	.build();

RecipeBuilder.newBuilder("auroraResonanceGeneratorBasic1", "auroraResonanceGenerator", basicTime, 1)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemInput(<minecraft:redstone>*1)
    .addItemOutput(<avaritia:resource:2>*2)
	.addEnergyPerTickOutput(750000)
    .setTime(22500, 24000)
	.build();

//<thermalfoundation:material:1024> 催化剂：炽焱

RecipeBuilder.newBuilder("auroraResonanceGeneratorBasic2", "auroraResonanceGenerator", basicTime / 2, 3)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemInput(<thermalfoundation:material:1024>*1)
    .addItemOutput(<avaritia:resource:2>*2)
	.addEnergyPerTickOutput(150000)
    .setTime(0, 22500)
	.build();

RecipeBuilder.newBuilder("auroraResonanceGeneratorBasic3", "auroraResonanceGenerator", basicTime / 2, 3)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemInput(<thermalfoundation:material:1024>*1)
    .addItemOutput(<avaritia:resource:2>*2)
	.addEnergyPerTickOutput(1500000)
    .setTime(22500, 24000)
	.build();

//<thermalfoundation:material:1024> 催化剂：凛冰

RecipeBuilder.newBuilder("auroraResonanceGeneratorBasic4", "auroraResonanceGenerator", basicTime * 3 / 2, 2)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemInput(<thermalfoundation:material:1025>*1)
    .addItemOutput(<avaritia:resource:2>*2)
	.addEnergyPerTickOutput(50000)
    .setTime(0, 22500)
	.build();

RecipeBuilder.newBuilder("auroraResonanceGeneratorBasic5", "auroraResonanceGenerator", basicTime * 3 / 2, 2)
    .addFluidInput(<liquid:auroral_fluid>*10)
    .addItemInput(<thermalfoundation:material:1025>*1)
    .addItemOutput(<avaritia:resource:2>*2)
	.addEnergyPerTickOutput(500000)
    .setTime(22500, 24000)
	.build();