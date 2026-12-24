import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

RecipeBuilder.newBuilder("acetic_acid_extraction_factory1", "acetic_acid_extraction_factory",5).
addEnergyPerTickInput(2500).
addFluidInput(<liquid:rice_vinegar>*2000).
addFluidOutput(<liquid:acetic_acid>*400).setChance(1.0).
addFluidOutput(<liquid:acetic_acid>*400).setChance(0.8).
addFluidOutput(<liquid:acetic_acid>*400).setChance(0.6).
addFluidOutput(<liquid:acetic_acid>*400).setChance(0.4).
addFluidOutput(<liquid:acetic_acid>*400).setChance(0.2).
build();

RecipeBuilder.newBuilder("acetic_acid_extraction_factory2", "acetic_acid_extraction_factory",5).
addEnergyPerTickInput(2500).
addFluidInput(<liquid:fruit_vinegar>*2000).
addFluidOutput(<liquid:acetic_acid>*400).setChance(1.0).
addFluidOutput(<liquid:acetic_acid>*400).setChance(0.8).
addFluidOutput(<liquid:acetic_acid>*400).setChance(0.6).
addFluidOutput(<liquid:acetic_acid>*400).setChance(0.4).
addFluidOutput(<liquid:acetic_acid>*400).setChance(0.2).
build();



