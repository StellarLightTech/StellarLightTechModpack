import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("lavatransformer1", "lavatransformer",1)
        .addFluidInput(<liquid:lava>
*100)
	.addFluidOutput(
<liquid:astralsorcery.liquidstarlight>
*2500)
	.build();

//
RecipeBuilder.newBuilder("lavatransformer2", "lavatransformer",1)
        .addFluidInput(<liquid:ic2uu_matter>
*200)
	.addFluidOutput(<liquid:stellar_colloid>

*50)
	.build();




//
RecipeBuilder.newBuilder("lavatransformer3", "lavatransformer",1)
        .addFluidInput(<liquid:stellar_colloid>
*1000)
	.addFluidOutput(<liquid:hot_stellar_colloid>

*1000)
	.build();
	


