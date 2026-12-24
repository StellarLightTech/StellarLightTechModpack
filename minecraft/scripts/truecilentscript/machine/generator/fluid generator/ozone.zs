import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("ozone_generator1a", "ozone_generator",3)
.addFluidInput(<liquid:oxygen>*432)
.addFluidOutput(<liquid:ozone_fluid>*288)
	.build();

//
RecipeBuilder.newBuilder("ozone_generator1b", "ozone_generator",3)
.addFluidInput(<liquid:liquidoxygen>*432)
.addFluidOutput(<liquid:ozone_fluid>*288)
	.build();


