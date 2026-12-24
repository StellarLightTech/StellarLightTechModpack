import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;



//
RecipeBuilder.newBuilder("gas_a", "gasburninggenerator", 10)
.addFluidInput(<liquid:hydrogen>
*500)
.addEnergyPerTickOutput(62500)
.build();

//
RecipeBuilder.newBuilder("gas_a0", "gasburninggenerator", 10)
.addFluidInput(<liquid:ic2hydrogen>
*500)
.addEnergyPerTickOutput(62500)
.build();

//
RecipeBuilder.newBuilder("gas_a1", "gasburninggenerator", 10)
.addFluidInput(<liquid:liquidhydrogen>
*500)
.addEnergyPerTickOutput(62500)
.build();

//
RecipeBuilder.newBuilder("gas_b", "gasburninggenerator", 10)
.addFluidInput(
<liquid:ethene>*125)
.addEnergyPerTickOutput(100000)
.build();

//
RecipeBuilder.newBuilder("gas_b_1", "gasburninggenerator", 10)
.addFluidInput(<liquid:liquidethene>*125)
.addEnergyPerTickOutput(100000)
.build();


//
RecipeBuilder.newBuilder("gas_c", "gasburninggenerator", 10)
.addFluidInput(
<liquid:ic2biogas>*300)
.addEnergyPerTickOutput(240000)
.build();



