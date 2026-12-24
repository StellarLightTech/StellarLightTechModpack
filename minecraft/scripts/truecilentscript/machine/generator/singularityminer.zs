#priority 5501
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.block.IBlockState;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.world.IWorld;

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
import mods.modularmachinery.Sync;

import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;
import mods.modularmachinery.RecipeAdapterBuilder;
 
import crafttweaker.entity.IEntity;
import crafttweaker.entity.IEntityDefinition;

import crafttweaker.block.IBlock;
import crafttweaker.item.IItemDefinition;

import mods.modularmachinery.MachineStructureFormedEvent;
import mods.modularmachinery.MachineController;
import mods.modularmachinery.BlockArrayBuilder;
import mods.modularmachinery.BlockArray;
import mods.modularmachinery.MachineRegistry;
import mods.modularmachinery.MultiBlockModifierReplacement;
import mods.modularmachinery.MachineBuilder;
import mods.modularmachinery.MultiblockModifierBuilder;
import mods.modularmachinery.RecipeEvent;
import mods.modularmachinery.RecipeTickEvent;

MMEvents.onControllerGUIRender("basesingularityminer", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    var info as string[] = [
        "§d<♦><♦><♦> 通用凝聚星采掘仪 <♦><♦><♦>",
    ];
    event.extraInfo = info;
});

RecipeBuilder.newBuilder("basesingularityminer0", "basesingularityminer",6000).
addEnergyPerTickInput(1200000000).
addItemInput(<appliedenergistics2:material:47>*16).
addItemOutput(<avaritia:singularity:1>).setChance(0.5).
addItemOutput(<avaritia:singularity>).setChance(0.7).
addItemOutput(<avaritia:singularity:2>).setChance(0.6).
addItemOutput(<avaritia:singularity:3>).setChance(0.75).
addItemOutput(<avaritia:singularity:11>).setChance(0.25).
addItemOutput(<avaritia:singularity:4>).setChance(0.9).
addItemOutput(<avaritia:singularity:9>).setChance(0.4).
addItemOutput(<avaritia:singularity:5>).setChance(0.7).
addItemOutput(<avaritia:singularity:8>).setChance(0.6).
addItemOutput(<avaritia:singularity:6>).setChance(0.7).
addItemOutput(<avaritia:singularity:7>).setChance(0.65).
addItemOutput(<avaritia:singularity:13>).setChance(0.3).
addItemOutput(<avaritia:singularity:14>).setChance(0.1).
addItemOutput(<stlpigmod:aluminium_singularity>).setChance(0.5).
addItemOutput(<contenttweaker:stardata>).setChance(0.2).
build();