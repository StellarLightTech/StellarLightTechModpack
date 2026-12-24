import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("nuclearreaction12", "nuclearreaction2",2)
        .addFluidInput(

<liquid:hot_fluid>*5)
	.addFluidOutput(<liquid:water>

*5)
        .addEnergyPerTickOutput(2536000)
	.build();


//
RecipeBuilder.newBuilder("nuclearreaction1", "nuclearreaction",8)
        .addFluidInput(
<liquid:water>
*250)
        .addItemInput(<minecraft:stone>

*16)
	.addFluidOutput(
<liquid:hot_fluid>
*175)
	.build();

//
RecipeBuilder.newBuilder("nuclearreaction2", "nuclearreaction",8)
        .addFluidInput(
<liquid:water>
*250)
        .addItemInput(<minecraft:stone:1>

*16)
	.addFluidOutput(
<liquid:hot_fluid>
*200)
	.build();


//
RecipeBuilder.newBuilder("nuclearreaction3", "nuclearreaction",8)
        .addFluidInput(
<liquid:water>
*250)
        .addItemInput(<minecraft:stone:5>*16)
	.addFluidOutput(
<liquid:hot_fluid>
*225)
	.build();

//
RecipeBuilder.newBuilder("nuclearreaction3", "nuclearreaction",8)
        .addFluidInput(
<liquid:water>
*250)
        .addItemInput(<minecraft:stone:4>*16)
	.addFluidOutput(
<liquid:hot_fluid>
*250)
	.build();

