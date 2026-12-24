//nightmareGenerator
import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//<botanicadds:gaia_shard> 盖亚碎片
//<draconicevolution:chaos_shard:2> 小馄饨
//<extrabotany:nightmarefuel> 梦魇燃料
RecipeBuilder.newBuilder("nightmareGenerator0", "nightmareGenerator", 900)
    .addManaInput(50000)
    .addItemInput(<botanicadds:gaia_shard>*1).setChance(0.05)
    .addItemInput(<minecraft:coal:1>*8)
	.addEnergyPerTickOutput(240000)
	.build();

RecipeBuilder.newBuilder("nightmareGenerator1", "nightmareGenerator", 900)
    .addManaInput(120000)
    .addItemInput(<botanicadds:gaia_shard>*1).setChance(0.05)
    .addItemInput(<extrabotany:nightmarefuel>*4)
	.addEnergyPerTickOutput(400000)
	.build();