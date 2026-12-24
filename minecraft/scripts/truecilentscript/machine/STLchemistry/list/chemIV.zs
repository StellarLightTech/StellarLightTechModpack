#priority 6004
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
RecipeBuilder.newBuilder("chemmachineCe1", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:cerium_dioxide_slurry>*666)
	.addFluidInput(<liquid:ammonium_chloride>*876)
	.addFluidInput(<liquid:liquidhydrogen>*288)
	.addFluidOutput(<liquid:cerium_chloride>*876)
	.addFluidOutput(<liquid:ammonia>*876)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCe2", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:cerium_chloride>*2304)
	.addFluidInput(<liquid:oxalic_acid>*876)
	.addFluidOutput(<liquid:cerium_oxalate>*1440)
	.addFluidOutput(<liquid:liquidhydrogenchloride>*1728)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCe3", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:cerium_oxalate>*2304)
	.addFluidInput(<liquid:high_purity_vitreous_carbon_fluid>*876)
	.addFluidOutput(<liquid:cerium_slurry>*1440)
	.addFluidOutput(<liquid:carbon_monoxide>*2592)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCnm1", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:high_purity_vitreous_carbon_fluid>*576)
	.addFluidInput(<liquid:propylene>*1440)
	.addFluidInput(<liquid:liquidethene>*1440)
	.addFluidOutput(<liquid:deposited_nanocarbon_fluid>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCnm2", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:ic2uu_matter>*100)
    .addFluidInput(<liquid:neutron>*3)
	.addFluidOutput(<liquid:fusion_catalyzer>*5)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCnm3", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:deposited_nanocarbon_fluid>*576)
	.addFluidInput(<liquid:fusion_catalyzer>*5)
	.addFluidInput(<liquid:gold_extract>*144)
	.addFluidOutput(<liquid:carbon_nanotube_fluid>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineHSbF6", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:hydrofluoric_acid>*144)
	.addFluidInput(<liquid:anmony_v_luoride>*144)
	.addFluidOutput(<liquid:turbine_etching_solution>*144)
	.build();

//
RecipeBuilder.newBuilder("chemmachineLaNd", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:lanthanum_neodymium_slurry>*1152)
	.addFluidInput(<liquid:stellar_colloid>*1152)
	.addFluidOutput(<liquid:lanthanum_slurry>*576)
	.addFluidOutput(<liquid:neodymium_slurry>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineLaX1", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:potassium_flourocarbonate_lanthanum_ore_slurry>*576)
	.addFluidInput(<liquid:nitric_acid>*2016)
	.addFluidOutput(<liquid:lanthanum_cerium_flourocarbonate_rare_earth_turbid_solution>*1152)
	.build();

//
RecipeBuilder.newBuilder("chemmachineLaX2", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:lanthanum_cerium_flourocarbonate_rare_earth_turbid_solution>*1152)
	.addFluidInput(<liquid:high_pressure_steam>*1152)
	.addFluidOutput(<liquid:exhaust_steam>*3456)
	.addFluidOutput(<liquid:steam_cracked_lanthanum_cerium_flourocarbonate_slurry>*1152)
	.build();

//
RecipeBuilder.newBuilder("chemmachineLaX3", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:steam_cracked_lanthanum_cerium_flourocarbonate_slurry>*1152)
	.addFluidInput(<liquid:sodium_fluorosilicate>*288)
	.addFluidOutput(<liquid:prepared_lanthanum_cerium_flourocarbonate_slurry>*1440)
	.build();

//
RecipeBuilder.newBuilder("chemmachineLaX4", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:rare_earth_oxide_slurry>*1152)
	.addFluidInput(<liquid:acetone>*1152)
	.addFluidOutput(<liquid:lanthanum_neodymium_slurry>*1152)
	.addFluidOutput(<liquid:samarium_holmium_slurry>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNq1", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:naquadah_mud>*666)
	.addFluidInput(<liquid:turbine_etching_solution>*999)
	.addFluidOutput(<liquid:thick_naquadah_liquids>*666)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNq2", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:thick_naquadah_liquids>*1440)
	.addFluidInput(<liquid:naoh>*576)
	.addFluidOutput(<liquid:naquadah_liquids>*1296)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNq3", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:naquadah_liquids>*666)
	.addFluidInput(<liquid:gold_extract>*66)
	.addFluidOutput(<liquid:concentrated_naquadah_liquids>*555)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNq4", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:concentrated_naquadah_liquids>*666)
	.addFluidInput(<liquid:neutron>*222)
	.addFluidOutput(<liquid:pure_naquadah_liquids>*444)
	.build();

//
RecipeBuilder.newBuilder("chemmachinePAcid1", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:prismarine_solution_fluid>*1000)
	.addFluidInput(<liquid:hydrofluoric_acid>*720)
	.addFluidInput(<liquid:hydrogen_peroxide_fluid>*720)
	.addFluidOutput(<liquid:prismarine_solution_good_fluid>*1440)
	.build();

//
RecipeBuilder.newBuilder("chemmachinePAcid2", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:prismarine_solution_good_fluid>*1440)
	.addFluidInput(<liquid:nitrobenzene_fluid>*1440)
	.addFluidOutput(<liquid:nitrobenzene_prismarine_solution_fluid>*1440)
	.build();

//
RecipeBuilder.newBuilder("chemmachinePAcid3", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:nitrobenzene_prismarine_solution_fluid>*720)
	.addFluidInput(<liquid:molten_crystalline_alloy>*1440)
	.addFluidInput(<liquid:stellar_colloid>*1440)
	.addFluidOutput(<liquid:prismatic_acid>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRbGas", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:rubidium>*288)
	.addFluidInput(<liquid:pyrotheum>*1440)
	.addFluidOutput(<liquid:rubidium_vapor>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineSmHo", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:samarium_holmium_slurry>*1152)
	.addFluidInput(<liquid:stellar_colloid>*1152)
	.addFluidOutput(<liquid:samarium_slurry>*576)
	.addFluidOutput(<liquid:holmium_slurry>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachinenanogold", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:gold_solution>*4320)
    .addFluidInput(<liquid:gold_extract>*288)
	.addFluidOutput(<liquid:nano_gold>*144)
	.addFluidOutput(<liquid:aquaregia_liquids>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachinephMD1", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:glycine_acid>*288)
	.addFluidInput(<liquid:glycine_oxidase>*1152)
	.addFluidOutput(<liquid:glyoxylic_acid>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachinephMD2", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:glyoxylic_acid>*288)
	.addFluidInput(<liquid:methylamine>*576)
	.addFluidOutput(<liquid:diaminoacetone>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachinephMD3", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:diaminoacetone>*288)
	.addFluidInput(<liquid:aluminium_chloride>*288)
	.addFluidOutput(<liquid:imidazole>*288)
	.addFluidOutput(<liquid:ammonia>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinephCf1", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:californium_252>*288)
	.addFluidInput(<liquid:californium_249>*288)
	.addFluidInput(<liquid:fusion_catalyzer>*1)
	.addFluidOutput(<liquid:californium_liquids>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachinephCf2", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:californium_251>*288)
	.addFluidInput(<liquid:californium_250>*288)
	.addFluidInput(<liquid:fusion_catalyzer>*1)
	.addFluidOutput(<liquid:californium_liquids>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachinepacs", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:prismatic_acid>*288)
	.addFluidInput(<liquid:cesium_matter>*288)
	.addFluidOutput(<liquid:prismatic_acid_cesium>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachinenaqtbu", "chemmachine_iv",10)
	.addEnergyPerTickInput(65536)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:pure_naquadah_liquids>*1000)
	.addFluidInput(<liquid:fuel_tbu_fluoride>*1000)
	.addFluidOutput(<liquid:naquadah_tbu>*1000)
	.build();

