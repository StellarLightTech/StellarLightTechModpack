import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("starlight1", "star_power_station",1)
	.addEnergyPerTickOutput(256)
	.build();

//
RecipeBuilder.newBuilder("starlight2", "large_star_power_station",1)
	.addEnergyPerTickOutput(6144)
// environment
.setTime(3500, 23500)
	.build();

