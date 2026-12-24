#priority 55
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;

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

//
MMEvents.onControllerGUIRender("zeroone", function(event as ControllerGUIRenderEvent) {
    val info as string[] = [
        "§b<♦><♦><♦> 数据生成机 <♦><♦><♦>",
        "§9用于生成实体化的0数据和1数据",
    ];

    event.extraInfo = info;
});

RecipeBuilder.newBuilder("zeroone0", "zeroone",400).
addEnergyPerTickInput(8000).
addItemOutput(<contenttweaker:zero>*1).setChance(0.75).
addItemOutput(<contenttweaker:one>*1).setChance(0.75).
addItemOutput(<contenttweaker:zero>*1).setChance(0.5).
addItemOutput(<contenttweaker:one>*1).setChance(0.5).
addItemOutput(<contenttweaker:zero>*1).setChance(0.25).
addItemOutput(<contenttweaker:one>*1).setChance(0.25).
build();