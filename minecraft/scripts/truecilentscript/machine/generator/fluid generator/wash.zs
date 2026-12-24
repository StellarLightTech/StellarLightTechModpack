import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("scrubberunit1", "scrubberunit",3)
.addFluidInput(<liquid:liquidchlorine>*5)
.addFluidInput(<liquid:brine>*20)
.addFluidOutput(<liquid:cl2_pure>*5)
	.build();

//
RecipeBuilder.newBuilder("largedistiller1", "largedistiller",10)
.addFluidInput(<liquid:water>*2500)
.addFluidOutput(<liquid:ic2distilled_water>*2500)
	.build();

//
RecipeBuilder.newBuilder("airseparationequipment1", "airseparationequipment",2)
.addEnergyPerTickInput(1080)
.addFluidOutput(<liquid:helium>*300)
	.build();

//
RecipeBuilder.newBuilder("arseparationequipment1", "arseparationequipment",2)
.addEnergyPerTickInput(2160000)
.addFluidOutput(<liquid:argon>*300)
	.build();

