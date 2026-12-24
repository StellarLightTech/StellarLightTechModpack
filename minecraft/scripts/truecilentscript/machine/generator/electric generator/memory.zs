import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("memory0", "memoriestower",2750)
        .addItemInput(<contenttweaker:memories>*1)
        .addEnergyPerTickOutput(64825000)
//mana
.addManaPerTickOutput(1850)
	.build();