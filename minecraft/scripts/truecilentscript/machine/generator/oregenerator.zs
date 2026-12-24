#priority 5500
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.FactoryRecipeTickEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.SmartInterfaceUpdateEvent;

import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;

import mods.modularmachinery.IMachineController;
import mods.modularmachinery.SmartInterfaceData;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.SmartInterfaceType;
import mods.modularmachinery.FactoryRecipeThread;

import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;

RecipeBuilder.newBuilder("mixedliquidoreminer0", "mixedliquidoreminer",20).
addEnergyPerTickInput(3240000).
addItemInput(<minecraft:stone>*32).
addFluidInput(
<liquid:aerotheum>*750).
addFluidInput(
<liquid:cryotheum>
*750).
addFluidInput(<liquid:petrotheum>
*750).
addFluidInput(<liquid:pyrotheum>*750).
addItemOutput(<minecraft:gold_ore>).setChance(0.5).
addItemOutput(<minecraft:iron_ore>).setChance(0.7).
addItemOutput(<minecraft:coal_ore>).setChance(0.85).
addItemOutput(<minecraft:lapis_ore>).setChance(0.6).
addItemOutput(<minecraft:diamond_ore>).setChance(0.3).
addItemOutput(<minecraft:redstone_ore>).setChance(0.75).
addItemOutput(<minecraft:emerald_ore>).setChance(0.25).
addItemOutput(<minecraft:quartz_ore>).setChance(0.9).
addItemOutput(<appliedenergistics2:quartz_ore>).setChance(0.8).
addItemOutput(<appliedenergistics2:charged_quartz_ore>).setChance(0.35).
addItemOutput(<astralsorcery:blockcustomore>).setChance(0.75).
addItemOutput(<astralsorcery:blockcustomore:1>).setChance(0.75).
addItemOutput(<contenttweaker:ender_shard_ore>).setChance(0.3).
addItemOutput(<ic2:resource:4>).setChance(0.2).
addItemOutput(<thermalfoundation:ore:5>).setChance(0.7).
addItemOutput(<nuclearcraft:ore:7>).setChance(0.6).
addItemOutput(<galacticraftplanets:item_basic_mars>).setChance(0.65).
addItemOutput(<galacticraftcore:meteoric_iron_raw>).setChance(0.8).
addItemOutput(<ic2:misc_resource:1>).setChance(0.4).
addItemOutput(<aoa3:emberstone_ore>).setChance(0.3).
addItemOutput(<aoa3:runium_ore>).setChance(0.15).
addItemOutput(<aoa3:ivory>).setChance(0.25).
addItemOutput(<contenttweaker:cesium_carbonate>).setChance(0.02).
addItemOutput(<contenttweaker:seraphinite>).setChance(0.03).
addItemOutput(<thaumadditions:mithrillium_nugget>).setChance(0.12).
addItemOutput(<environmentaltech:ionite_crystal>).setChance(0.3).
addItemOutput(<stellarlightresurrection:ancient_debris>).setChance(0.15).
addItemOutput(<matteroverdrive:dilithium_ore>).setChance(0.45).
addItemOutput(<matteroverdrive:tritanium_ore>).setChance(0.3).
addItemOutput(<contenttweaker:abyssal_ingot>).setChance(0.06).
addItemOutput(<appliedenergistics2:sky_stone_block>).setChance(0.6).
addItemOutput(<thaumcraft:nugget:10>).setChance(0.6).
addItemOutput(<stellarlightresurrection:bastnasite_ore>).setChance(0.15).
addItemOutput(<contenttweaker:four_ele_gem>).setChance(0.02).
addItemOutput(<contenttweaker:subtilis_spore>).setChance(0.03).
addItemOutput(<contenttweaker:glutamicum_powder>).setChance(0.03).
addItemOutput(<contenttweaker:alcaligenes_dry>).setChance(0.03).
addItemOutput(<contenttweaker:aspergillus_niger_dry>).setChance(0.03).
addItemOutput(<contenttweaker:xylinum_spore>).setChance(0.03).
addItemOutput(<stlpigmod:molybdenum_ore>).setChance(0.35).
addItemOutput(<stlpigmod:zinc_ore>).setChance(0.5).
addItemOutput(<stlpigmod:tungsten_ore>).setChance(0.5).
addRecipeTooltip("注意：§e飞扬之清风§f在120格高度以上会蒸发。").
build();

