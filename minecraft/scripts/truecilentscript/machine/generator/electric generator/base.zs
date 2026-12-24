import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;



//
RecipeBuilder.newBuilder("base", "basetower",1)
	.addEnergyPerTickInput(32)
	.addEnergyPerTickOutput(128)
	.build();