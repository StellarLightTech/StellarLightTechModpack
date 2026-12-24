import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("super0","super_parallel_stellarium_collector",8)
	.addItemOutput(<contenttweaker:stellarium_dust>)
	.build();

//
RecipeBuilder.newBuilder("small0","small_parallel_stellarium_collector",592)
	.addItemOutput(<contenttweaker:stellarium_dust>)
	.build();

//
RecipeBuilder.newBuilder("super1","super_parallel_neutron_collector",8)
	.addItemOutput(<avaritia:resource:2>)
	.build();

//
RecipeBuilder.newBuilder("small1","small_parallel_neutron_collector",592)
	.addItemOutput(<avaritia:resource:2>)
	.build();

//
RecipeBuilder.newBuilder("super2","super_parallel_zero_collector",8)
	.addItemOutput(<stlpigmod:zero_dust>)
	.build();

//
RecipeBuilder.newBuilder("small2","small_parallel_zero_collector",592)
	.addItemOutput(<stlpigmod:zero_dust>)
	.build();

