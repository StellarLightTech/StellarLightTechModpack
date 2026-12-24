import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("peat_generator1", "peat_generator",300)
        .addItemInput(<cyclicmagic:peat_fuel>*1)
        .addEnergyPerTickOutput(512)
	.build();

//
RecipeBuilder.newBuilder("peat_generator2", "peat_generator",300)
        .addItemInput(<cyclicmagic:peat_fuel_enriched>*1)
        .addEnergyPerTickOutput(4096)
	.build();
