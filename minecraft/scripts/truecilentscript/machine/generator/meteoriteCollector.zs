import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("meteoriteCollector0", "meteorite_collector",15).
addEnergyPerTickInput(45600000).
addItemInput(<appliedenergistics2:material:45>*1).
addItemOutput(<appliedenergistics2:sky_stone_block>*18).setChance(1.0).
addItemOutput(<stlpigmod:decay_crystal>).setChance(0.05).
build();

//
RecipeBuilder.newBuilder("meteoriteCollector1", "meteorite_collector",5).
addEnergyPerTickInput(369000000).
addItemInput(<galacticraftplanets:item_basic_asteroids:6>*1).
addItemOutput(<galacticraftplanets:item_basic_asteroids:6>*64).setChance(1.0).
addItemOutput(<stlpigmod:decay_crystal>).setChance(0.05).
build();

//
RecipeBuilder.newBuilder("meteoriteCollector2", "meteorite_collector",2).
addEnergyPerTickInput(639000000).
addItemInput(<galacticraftcore:item_basic_moon:1>*1).
addItemOutput(<appliedenergistics2:sky_stone_block>*52).setChance(1.0).
addItemOutput(<stlpigmod:decay_crystal>).setChance(0.05).
build();





