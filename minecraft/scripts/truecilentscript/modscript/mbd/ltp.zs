#loader multiblocked

import mods.multiblocked.MBDRegistry;
import mods.multiblocked.definition.ControllerDefinition;
import mods.multiblocked.definition.ComponentDefinition;
import mods.multiblocked.recipe.RecipeMap;

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

var zero = <contenttweaker:zero>;
var one = <contenttweaker:one>;
var definition as ComponentDefinition = MBDRegistry.getDefinition("stellarlight:aurora_binary_generator");
var abg = definition as ControllerDefinition;

