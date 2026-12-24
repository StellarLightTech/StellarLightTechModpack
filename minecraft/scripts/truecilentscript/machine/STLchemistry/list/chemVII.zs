#priority 6001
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
RecipeBuilder.newBuilder("chemmachineQuark01", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:sodium_plasma>*1000)
	.addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_01>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark02", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:sodium_plasma>*1000)
	.addFluidInput(<liquid:titanium_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_02>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark03", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:sodium_plasma>*1000)
	.addFluidInput(<liquid:iron_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_03>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark04", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:sodium_plasma>*1000)
	.addFluidInput(<liquid:sulfur_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_04>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark05", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:sodium_plasma>*1000)
	.addFluidInput(<liquid:boron_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_05>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark06", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:sodium_plasma>*1000)
	.addFluidInput(<liquid:nitrogen_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_06>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark07", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidInput(<liquid:titanium_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_07>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark08", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidInput(<liquid:iron_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_08>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark09", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidInput(<liquid:sulfur_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_09>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark10", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidInput(<liquid:boron_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_10>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark11", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidInput(<liquid:nitrogen_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_11>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark12", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:titanium_plasma>*1000)
	.addFluidInput(<liquid:iron_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_12>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark13", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:titanium_plasma>*1000)
	.addFluidInput(<liquid:sulfur_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_13>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark14", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:titanium_plasma>*1000)
	.addFluidInput(<liquid:boron_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_14>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark15", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:titanium_plasma>*1000)
	.addFluidInput(<liquid:nitrogen_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_15>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuark16", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:stable_liquid_base>*1000)
	.addFluidInput(<liquid:iron_plasma>*1000)
	.addFluidInput(<liquid:sulfur_plasma>*1000)
	.addFluidOutput(<liquid:stable_liquid_16>*1000)
	.build();

// 
RecipeBuilder.newBuilder("chemmachineQuarkBase", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addFluidInput(<liquid:sun_out_liquids>*500)
	.addFluidInput(<liquid:space_liquids>*500)
	.addFluidOutput(<liquid:stable_liquid_base>*1000)
	.build();
	
// 
RecipeBuilder.newBuilder("chemmachineQuarknebulium", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:main_sequence_star_crystal>*1000)
	.addFluidInput(<liquid:origin_liquids>*1440)
	.addFluidInput(<liquid:lunar_dissolution>*4320)
	.addFluidOutput(<liquid:nebulium>*1000)
	.build();
	
// 
RecipeBuilder.newBuilder("chemmachineQuarkECN", "chemmachine_vii",10)
	.addEnergyPerTickInput(4194304)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:nebulium>*1000)
	.addFluidInput(<liquid:end>*1440)
	.addFluidInput(<liquid:light_constant_domain>*288)
	.addFluidOutput(<liquid:end_constrained_nebulium>*1000)
	.build();


