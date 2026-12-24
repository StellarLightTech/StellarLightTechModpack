import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;



//
RecipeBuilder.newBuilder("emc2_a", "emc2", 45)
.addFluidInput(<liquid:fusion_catalyzer>*1)
.addItemInput(<avaritia:resource:4>*1)
.addEnergyPerTickOutput(1470500000)
.build();