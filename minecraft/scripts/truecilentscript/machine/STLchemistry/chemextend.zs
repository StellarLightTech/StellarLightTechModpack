#priority 6000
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

//
RecipeAdapterBuilder.create("chemmachine_ii", "modularmachinery:chemmachine_i")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 4.0, 1, false).build())
    .build();
	
//
RecipeAdapterBuilder.create("chemmachine_iii", "modularmachinery:chemmachine_ii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 4.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_iii", "modularmachinery:chemmachine_i")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 16.0, 1, false).build())
    .build();
	
//
RecipeAdapterBuilder.create("chemmachine_iv", "modularmachinery:chemmachine_iii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 4.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_iv", "modularmachinery:chemmachine_ii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 16.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_iv", "modularmachinery:chemmachine_i")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 64.0, 1, false).build())
    .build();
	
//
RecipeAdapterBuilder.create("chemmachine_v", "modularmachinery:chemmachine_iv")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 4.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_v", "modularmachinery:chemmachine_iii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 16.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_v", "modularmachinery:chemmachine_ii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 64.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_v", "modularmachinery:chemmachine_i")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 256.0, 1, false).build())
    .build();
	
//
RecipeAdapterBuilder.create("chemmachine_vi", "modularmachinery:chemmachine_v")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 4.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_vi", "modularmachinery:chemmachine_iv")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 16.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_vi", "modularmachinery:chemmachine_iii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 64.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_vi", "modularmachinery:chemmachine_ii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 256.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_vi", "modularmachinery:chemmachine_i")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 1024.0, 1, false).build())
    .build();
	
//
RecipeAdapterBuilder.create("chemmachine_vii", "modularmachinery:chemmachine_vi")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 4.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_vii", "modularmachinery:chemmachine_v")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 16.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_vii", "modularmachinery:chemmachine_iv")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 64.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_vii", "modularmachinery:chemmachine_iii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 256.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_vii", "modularmachinery:chemmachine_ii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 1024.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_vii", "modularmachinery:chemmachine_i")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 4096.0, 1, false).build())
    .build();
	
//
RecipeAdapterBuilder.create("chemmachine_viii", "modularmachinery:chemmachine_vii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 4.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_viii", "modularmachinery:chemmachine_vi")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 16.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_viii", "modularmachinery:chemmachine_v")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 64.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_viii", "modularmachinery:chemmachine_iv")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 256.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_viii", "modularmachinery:chemmachine_iii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 1024.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_viii", "modularmachinery:chemmachine_ii")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 4096.0, 1, false).build())
    .build();
RecipeAdapterBuilder.create("chemmachine_viii", "modularmachinery:chemmachine_i")
    .addModifier(RecipeModifierBuilder.create("modularmachinery:energy",   "input", 16384.0, 1, false).build())
    .build();