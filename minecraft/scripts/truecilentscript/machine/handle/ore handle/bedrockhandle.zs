import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("bedrockadsorptionmachine1", "bedrockadsorptionmachine",10)
        .addFluidInput(<liquid:bedrock_liquids>*1500)
	.addItemOutput(<stellarlightresurrection:bedrockium_ingot>*2)
	.build();