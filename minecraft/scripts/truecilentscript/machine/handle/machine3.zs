#loader crafttweaker reloadable

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("turbineetcher1", "turbineetcher",2)
        .addItemInput(<mekanismgenerators:generator:12>*8)
        .addItemInput(<mekanismgenerators:generator:10>*16)
        .addItemInput(<contenttweaker:circuit_core>*2)
        .addItemInput(<stlpigmod:singularity_circuit_group>*1)
	.addItemOutput(<mekanismgenerators:generator:11>*4)
        .addFluidInput(<liquid:turbine_etching_solution>*40000)
	.build();