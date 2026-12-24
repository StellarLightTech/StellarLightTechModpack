import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("waru1", "waru_towel",540)
	.addEnergyPerTickOutput(454000)
        .addItemInput(<thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "exanimis"}]})*2)
	.build();


//
RecipeBuilder.newBuilder("waru2", "waru_towel",540)
	.addEnergyPerTickOutput(80000)
        .addItemInput(<thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "tenebrae"}]})*2)
	.build();

//
RecipeBuilder.newBuilder("waru3", "waru_towel",540)
	.addEnergyPerTickOutput(15400)
        .addItemInput(<thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "vacuos"}]})*2)
	.build();

//
RecipeBuilder.newBuilder("waru4", "waru_towel",540)
	.addEnergyPerTickOutput(104000)
        .addItemInput(<thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "vitium"}]})*2)
	.build();

//
RecipeBuilder.newBuilder("waru5", "waru_towel",540)
	.addEnergyPerTickOutput(480000)
        .addItemInput(<thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "infernum"}]})*2)
	.build();

//
RecipeBuilder.newBuilder("waru6", "waru_towel",540)
	.addEnergyPerTickOutput(1056000)
        .addItemInput(<thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "caeles"}]})*2)
	.build();

//
RecipeBuilder.newBuilder("waru7", "waru_towel",540)
	.addEnergyPerTickOutput(620000)
        .addItemInput(<thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "exitium"}]})*2)
	.build();

//
RecipeBuilder.newBuilder("waru0", "waru_towel",540)
	.addEnergyPerTickOutput(33000)
        .addItemInput(<thaumcraft:crystal_essence>.withTag({Aspects: [{amount: 1, key: "alienis"}]})*2)
	.build();