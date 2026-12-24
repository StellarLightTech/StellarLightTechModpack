import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

RecipeBuilder.newBuilder("crystalminer0", "crystalminer",200).
addItemOutput(<thaumcraft:crystal_aer>*32).setChance(0.75).
addItemOutput(<thaumcraft:crystal_ignis>*32).setChance(0.75).
addItemOutput(<thaumcraft:crystal_aqua>*32).setChance(0.75).
addItemOutput(<thaumcraft:crystal_terra>*32).setChance(0.75).
addItemOutput(<thaumcraft:crystal_ordo>*32).setChance(0.75).
addItemOutput(<thaumcraft:crystal_perditio>*32).setChance(0.75).
addItemOutput(<thaumcraft:crystal_aer>*64).setChance(0.5).
addItemOutput(<thaumcraft:crystal_ignis>*64).setChance(0.5).
addItemOutput(<thaumcraft:crystal_aqua>*64).setChance(0.5).
addItemOutput(<thaumcraft:crystal_terra>*64).setChance(0.5).
addItemOutput(<thaumcraft:crystal_ordo>*64).setChance(0.5).
addItemOutput(<thaumcraft:crystal_perditio>*64).setChance(0.5).
build();