import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

val power = 4790000 as int;

RecipeBuilder.newBuilder("auroraFrequencyModulationGenerator0", "auroraFrequencyModulationGenerator", 200)
    .addItemInput(<contenttweaker:time_matter_0>*1)
	.addEnergyPerTickOutput(power)
    .setTime(20000, 24000)
	.build();

RecipeBuilder.newBuilder("auroraFrequencyModulationGenerator1", "auroraFrequencyModulationGenerator", 200)
    .addItemInput(<contenttweaker:time_matter_1>*1)
	.addEnergyPerTickOutput(power)
    .setTime(0, 4000)
	.build();

RecipeBuilder.newBuilder("auroraFrequencyModulationGenerator2", "auroraFrequencyModulationGenerator", 200)
    .addItemInput(<contenttweaker:time_matter_2>*1)
	.addEnergyPerTickOutput(power)
    .setTime(4000, 8000)
	.build();

RecipeBuilder.newBuilder("auroraFrequencyModulationGenerator3", "auroraFrequencyModulationGenerator", 200)
    .addItemInput(<contenttweaker:time_matter_3>*1)
	.addEnergyPerTickOutput(power)
    .setTime(8000, 12000)
	.build();

RecipeBuilder.newBuilder("auroraFrequencyModulationGenerator4", "auroraFrequencyModulationGenerator", 200)
    .addItemInput(<contenttweaker:time_matter_4>*1)
	.addEnergyPerTickOutput(power)
    .setTime(12000, 16000)
	.build();

RecipeBuilder.newBuilder("auroraFrequencyModulationGenerator5", "auroraFrequencyModulationGenerator", 200)
    .addItemInput(<contenttweaker:time_matter_5>*1)
	.addEnergyPerTickOutput(power)
    .setTime(16000, 20000)
	.build();