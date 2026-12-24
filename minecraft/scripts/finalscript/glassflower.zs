#loader crafttweaker reloadable

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("cyaninefinal", "cyanine",5000)
        .addItemInput(<stlpigmod:glassy_circuit_group>*64)
        .addItemInput(<stlpigmod:glassy_circuit_group>*64)
        .addItemInput(<stlpigmod:glassy_circuit_group>*64)
        .addItemInput(<stlpigmod:glassy_circuit_group>*64)
        .addFluidInput(
<liquid:astralsorcery.liquidstarlight>*2000000)
	.addItemOutput(<finalastra:glass_flower>*1
)
//starlight
.addStarlightInput(12000, "astralsorcery.constellation.terminus")
	.build();


