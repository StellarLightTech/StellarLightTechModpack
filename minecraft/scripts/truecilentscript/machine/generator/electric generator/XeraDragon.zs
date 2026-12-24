import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("XD1", "super_dragon_mechine",5000*200)
        .addItemInput(<draconicevolution:draconium_block>*8)
	.addItemOutput(<draconicevolution:draconic_block>*1)
        .addEnergyPerTickOutput(812500)
	.build();

//
RecipeBuilder.newBuilder("XD2", "super_dragon_mechine",5000*200)
        .addItemInput(<draconicevolution:draconic_block>*8)
	.addItemOutput(<draconicevolution:chaos_shard>*1)
        .addEnergyPerTickOutput(72500000)
	.build();

//
RecipeBuilder.newBuilder("XD3", "super_dragon_mechine",5000*200)
        .addItemInput(<draconicevolution:chaos_shard>*8)
	.addItemOutput(<avaritia:resource:4>*1)
        .addEnergyPerTickOutput(950000000)
	.build();
