#reloadable
import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeModifier;
import mods.modularmachinery.RecipeModifierBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

val modiferNumber = 10 as int;

val modifers = [5, 6, 5, 3, 3, 3, 3, 10, 15, 50] as float[];
val modiferItems = [<stlpigmod:aurora_glassy_carbon_rod>,
                        <contenttweaker:unstable_aurora_crystal>,
                        <contenttweaker:au_ball>,
                        <theaurorian:trophymoonqueen>,
                        <theaurorian:trophyspider>,
                        <theaurorian:trophykeeper>, 
                        <theaurorian:auroriansteel>,
                        <contenttweaker:tier_six_singularity>,
                        <contenttweaker:au_emitter>,
                        <contenttweaker:aurora_core>] as IIngredient[];

val specialBuilder = RecipeBuilder.newBuilder("auroraGeomagneticGeneratorSpecial", "auroraGeomagneticGenerator", 1, 1)
	.addEnergyPerTickOutput(31000000)
    .setTime(22500, 24000) as RecipePrimer;

/*
val normalBuilder = RecipeBuilder.newBuilder("auroraGeomagneticGeneratorNormal", "auroraGeomagneticGenerator", 1, 0)
	.addEnergyPerTickOutput(32000)
    .setTime(0, 22500) as RecipePrimer;
*/

for i in 0 to modiferNumber {

    /*
    normalBuilder.addCatalystInput(modiferItems[i], 
        ["作为催化剂, 使能量生产速度增加" ~ modifers[i] ~ "%"], 
        [RecipeModifierBuilder.create("modularmachinery:energy", "output", 1.0 + modifers[i] / 100.0, 1, false).build()]).setChance(0);
    */

    specialBuilder.addCatalystInput(modiferItems[i], 
        ["作为催化剂, 使能量生产速度增加" ~ modifers[i] ~ "%"], 
        [RecipeModifierBuilder.create("modularmachinery:energy", "output", 1.0 + modifers[i] / 100.0, 1, false).build()]).setChance(0);

}

//normalBuilder.build();
specialBuilder.build();