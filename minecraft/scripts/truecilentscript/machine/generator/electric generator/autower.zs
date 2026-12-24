import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("aurora123", "auroratower",250)
    .addItemInput(<contenttweaker:au_alloy>*64)
    .addItemInput(<theaurorian:umbraingot>*64)
    .addItemInput(<theaurorian:moonstoneingot>*64)
    .addItemInput(<theaurorian:ceruleaningot>*64)
    .addItemInput(<theaurorian:crystallineingot>*64)
    .addItemInput(<theaurorian:aurorianiteingot>*64)
    .addFluidInput(<liquid:gold_extract>*50)
    .addFluidInput(<liquid:auroral_fluid>*350)
	.addItemOutput(<theaurorian:auroriansteel>*16)
    .addEnergyPerTickOutput(32500000)
	.build();

