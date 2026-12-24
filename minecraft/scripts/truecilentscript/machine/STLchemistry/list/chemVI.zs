#priority 6002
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
RecipeBuilder.newBuilder("chemmachineRadox1", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:ultralight_radox>*1000)
	.addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidOutput(<liquid:cracked_radox>*1000)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRadox2", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:light_radox>*1000)
	.addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidOutput(<liquid:ultralight_radox>*500)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRadox3", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:radox_gas>*2000)
    .addFluidInput(<liquid:titanium_plasma>*1000)
	.addFluidInput(<liquid:oxygen_plasma>*7500)
	.addFluidOutput(<liquid:radox_polymer>*2000)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCeleAcid1", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:ascension_mushroom_broth>*14400)
	.addFluidInput(<liquid:gold_extract>*2880)
	.addFluidOutput(<liquid:crude_celestic_acid>*8000)
	.addFluidOutput(<liquid:xenoxene>*500)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid2", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:crude_celestic_acid>*8000)
	.addFluidInput(<liquid:aluminium_chloride>*5760)
	.addFluidOutput(<liquid:crude_celestic_acid>*19980)
	.addFluidOutput(<liquid:clarified_celestic_acid>*8000)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid3", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:clarified_celestic_acid>*8000)
	.addFluidInput(<liquid:hot_stellar_colloid>*2000)
	.addFluidOutput(<liquid:celestic_acid>*1152)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCeleAcid4", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:celestic_acid>*8000)
	.addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidInput(<liquid:argon_plasma>*1000)
	.addFluidOutput(<liquid:activated_celestic_acid>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid5", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:activated_celestic_acid>*288)
	.addFluidInput(<liquid:liquidhydrogen>*288)
	.addFluidInput(<liquid:formaldehyde>*288)
	.addFluidOutput(<liquid:celestic_hydroxyacetic_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid6", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:activated_celestic_acid>*576)
	.addFluidInput(<liquid:carbon_monoxide>*576)
	.addFluidOutput(<liquid:celestic_malonic_acid>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid7", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:celestic_hydroxyacetic_acid>*576)
	.addFluidInput(<liquid:methane_fluid>*576)
	.addFluidInput(<liquid:ph_liquids>*576)
	.addFluidOutput(<liquid:celestic_benzoic_acid>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid8", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:celestic_hydroxyacetic_acid>*576)
	.addFluidInput(<liquid:methane_fluid>*576)
	.addFluidInput(<liquid:ph_liquids>*576)
	.addFluidOutput(<liquid:celestic_benzoic_acid>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCeleAcid9", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:celestic_malonic_acid>*288)
	.addFluidInput(<liquid:methanol>*576)
	.addFluidOutput(<liquid:methyl_celestic_malonate>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid10", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:methyl_celestic_malonate>*288)
	.addFluidInput(<liquid:carbon_monoxide>*288)
	.addFluidOutput(<liquid:celestic_succinic_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid11", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:celestic_succinic_acid>*1152)
	.addFluidInput(<liquid:celestic_benzoic_acid>*2880)
	.addFluidOutput(<liquid:composite_celestic_carboxylic_acid>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid12a", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:composite_celestic_carboxylic_acid>*288)
	.addFluidInput(<liquid:ethanol>*576)
	.addFluidInput(<liquid:sulfuric_acid>*1152)
	.addFluidOutput(<liquid:celestic_polyester_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid12b", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:composite_celestic_carboxylic_acid>*288)
	.addFluidInput(<liquid:ethanol>*576)
	.addFluidInput(<liquid:sulfuricacid>*1152)
	.addFluidOutput(<liquid:celestic_polyester_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid12c", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:composite_celestic_carboxylic_acid>*288)
	.addFluidInput(<liquid:ethanol>*576)
	.addFluidInput(<liquid:sulphuricacid>*1152)
	.addFluidOutput(<liquid:celestic_polyester_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCeleAcid13", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:celestic_polyester_acid>*1152)
	.addFluidInput(<liquid:oganesson>*3456)
	.addFluidOutput(<liquid:polymeric_organic_celestic_og>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCelelgn", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:rainbow_metal_liquids>*576)
	.addFluidInput(<liquid:molten_enriched_silicate_naquadah_alloy>*1152)
	.addFluidOutput(<liquid:molten_rhugnor>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineDTPFt1", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:fusion_catalyzer>*100)
    .addFluidInput(<liquid:iron_plasma>*1000)
	.addFluidInput(<liquid:boron_plasma>*1000)
	.addFluidOutput(<liquid:ultima_catalyst_t1>*1000)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineDTPFt2", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:ultima_catalyst_t1>*1000)
    .addFluidInput(<liquid:sulfur_plasma>*1000)
	.addFluidInput(<liquid:nitrogen_plasma>*1000)
	.addFluidOutput(<liquid:ultima_catalyst_t2>*1000)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineDTPFt3", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:ultima_catalyst_t2>*1000)
    .addFluidInput(<liquid:silver_plasma>*1000)
	.addFluidInput(<liquid:titanium_plasma>*1000)
	.addFluidOutput(<liquid:ultima_catalyst_t3>*1000)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineDTPFt4", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:ultima_catalyst_t3>*1000)
    .addFluidInput(<liquid:sun_out_liquids>*1000)
	.addFluidInput(<liquid:sun_liquids>*1000)
	.addFluidOutput(<liquid:ultima_catalyst_t4>*1000)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineDTPFt5", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:ultima_catalyst_t4>*1000)
    .addFluidInput(<liquid:raw_starmatter>*1000)
	.addFluidInput(<liquid:polychrome_crystalline>*1000)
	.addFluidOutput(<liquid:ultima_catalyst_t5>*1000)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCryAOA1", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:crystal_blue_essence>*576)
    .addFluidInput(<liquid:nv_liquids>*576)
    .addFluidInput(<liquid:molten_crystalline_alloy>*1440)
	.addFluidOutput(<liquid:ethereal_crystal_blue>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCryAOA2", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addFluidInput(<liquid:crystal_blue_essence>*576)
    .addFluidInput(<liquid:hot_stellar_colloid>*2000)
	.addFluidOutput(<liquid:colloid_crystal_blue>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCryAOA3", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addFluidInput(<liquid:ethereal_crystal_blue>*576)
    .addFluidInput(<liquid:titanium_plasma>*500)
	.addFluidOutput(<liquid:ionic_crystal_blue_titanium>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCryAOA4", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:ethereal_crystal_blue>*576)
    .addFluidInput(<liquid:chroma_crystal_blue_essence>*576)
    .addFluidInput(<liquid:molten_chromatic_glass>*288)
	.addFluidOutput(<liquid:polychrome_crystalline>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineSunMagnet", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:raw_starmatter>*1000)
	.addFluidInput(<liquid:sun_liquids>*1000)
	.addFluidInput(<liquid:magnetic_matter_fluid>*1440)
	.addFluidOutput(<liquid:magnetohydrodynamically_constrained_starmatter>*750)
	.build();

//
RecipeBuilder.newBuilder("chemmachineliquidoriginmatter", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:raw_starmatter>*1000)
	.addFluidInput(<liquid:spatial_fluid>*1440)
	.addFluidInput(<liquid:ultimate_residue>*1000)
	.addFluidOutput(<liquid:primordial_matter>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineliquidfloatium1", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:radox_cracked_floatium_slurry>*576)
	.addFluidInput(<liquid:prismatic_acid>*576)
	.addFluidOutput(<liquid:prismatic_acid_floatium>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineliquidfloatium2", "chemmachine_vi",10)
	.addEnergyPerTickInput(1048576)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:prismatic_acid_floatium>*576)
	.addFluidInput(<liquid:prismatic_acid>*576)
	.addFluidOutput(<liquid:prismatic_acid_cesium>*576)
	.addFluidOutput(<liquid:floatium_liquids>*576)
	.build();