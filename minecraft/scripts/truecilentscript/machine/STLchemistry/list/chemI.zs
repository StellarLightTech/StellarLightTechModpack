#priority 6007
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
RecipeBuilder.newBuilder("chemmachineSCl2", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:sulfur>*1000)
	.addFluidInput(<liquid:cl2_pure>*2000)
	.addFluidOutput(<liquid:sulfur_dichloride>*1000)
	.build();

//
RecipeBuilder.newBuilder("chemmachineH3PO4a", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:phosphoric_mud>*666)
	.addFluidInput(<liquid:sulfuric_acid>*3330)
	.addFluidOutput(<liquid:phosphoric_acid>*1998)
	.addFluidOutput(<liquid:liquidhydrogenchloride>*666)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineH3PO4b", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:phosphoric_mud>*666)
	.addFluidInput(<liquid:sulfuricacid>*3330)
	.addFluidOutput(<liquid:phosphoric_acid>*1998)
	.addFluidOutput(<liquid:liquidhydrogenchloride>*666)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineH3PO4c", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:phosphoric_mud>*666)
	.addFluidInput(<liquid:sulphuricacid>*3330)
	.addFluidOutput(<liquid:phosphoric_acid>*1998)
	.addFluidOutput(<liquid:liquidhydrogenchloride>*666)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCra", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:emberstoneliquids>*666)
	.addFluidInput(<liquid:sulfuric_acid>*3330)
	.addFluidOutput(<liquid:liquid_chromium>*666)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCrb", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:emberstoneliquids>*666)
	.addFluidInput(<liquid:sulfuricacid>*3330)
	.addFluidOutput(<liquid:liquid_chromium>*666)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCrc", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:emberstoneliquids>*666)
	.addFluidInput(<liquid:sulphuricacid>*3330)
	.addFluidOutput(<liquid:liquid_chromium>*666)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinemethbase", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:liquidhydrogen>*1152)
	.addFluidInput(<liquid:carbon_dioxide>*288)
	.addFluidInput(<liquid:astralsorcery.liquidstarlight>*250)
	.addFluidOutput(<liquid:methane_fluid>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineAcetonea", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:propylene>*666)
	.addFluidInput(<liquid:oxygen>*666)
	.addFluidOutput(<liquid:acetone>*666)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineAcetoneb", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:propylene>*666)
	.addFluidInput(<liquid:liquidoxygen>*666)
	.addFluidOutput(<liquid:acetone>*666)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineHCOONa", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:carbon_monoxide>*288)
	.addFluidInput(<liquid:sodium_hydroxide_solution>*288)
	.addFluidOutput(<liquid:sodium_formate>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachine2COONaa", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:carbon_monoxide>*576)
	.addFluidInput(<liquid:oxygen>*288)
	.addFluidOutput(<liquid:sodium_oxalate>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachine2COONab", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:carbon_monoxide>*576)
	.addFluidInput(<liquid:liquidoxygen>*288)
	.addFluidOutput(<liquid:sodium_oxalate>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineH2C2O4a", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:sodium_oxalate>*288)
	.addFluidInput(<liquid:sulfuric_acid>*288)
	.addFluidOutput(<liquid:oxalic_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineH2C2O4b", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:sodium_oxalate>*288)
	.addFluidInput(<liquid:sulfuricacid>*288)
	.addFluidOutput(<liquid:oxalic_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineH2C2O4c", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:sodium_oxalate>*288)
	.addFluidInput(<liquid:sulphuricacid>*288)
	.addFluidOutput(<liquid:oxalic_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineNH4Cl", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:ammonia>*288)
	.addFluidInput(<liquid:liquidhydrogenchloride>*288)
	.addFluidOutput(<liquid:ammonium_chloride>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineAlCl3", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:cl2_pure>*864)
	.addFluidInput(<liquid:aluminum>*576)
	.addFluidOutput(<liquid:aluminium_chloride>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCONH22", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:ammonia>*576)
	.addFluidInput(<liquid:carbon_dioxide>*288)
	.addFluidOutput(<liquid:urea_liquids>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinephCHO", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:ph_liquids>*576)
	.addFluidInput(<liquid:carbon_monoxide>*576)
	.addFluidOutput(<liquid:benzaldehyde>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineMECHO", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:methane_fluid>*576)
	.addFluidInput(<liquid:liquidhydrogen>*1152)
	.addFluidOutput(<liquid:formaldehyde>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineEtCHOa", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:liquidethene>*576)
	.addFluidInput(<liquid:oxygen>*576)
	.addFluidInput(<liquid:dist_water>*500)
	.addFluidOutput(<liquid:acetaldehyde>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineEtCHOb", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:liquidethene>*576)
	.addFluidInput(<liquid:liquidoxygen>*576)
	.addFluidInput(<liquid:dist_water>*500)
	.addFluidOutput(<liquid:acetaldehyde>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineI2", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:sodium_iodide>*576)
	.addFluidInput(<liquid:liquidhydrogenchloride>*576)
	.addFluidOutput(<liquid:brine>*576)
	.addFluidOutput(<liquid:iodine_liquids>*288)
	.addFluidOutput(<liquid:liquidhydrogen>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineCH3I", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:iodine_liquids>*288)
	.addFluidInput(<liquid:methane_fluid>*576)
	.addFluidOutput(<liquid:methyliodide_liquids>*576)
	.addFluidOutput(<liquid:liquidhydrogen>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineH2S", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:sulfur>*288)
	.addFluidInput(<liquid:liquidhydrogen>*288)
	.addFluidOutput(<liquid:hydrogen_sulfide>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineHYSZ1", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:propylene>*288)
	.addFluidInput(<liquid:cl2_pure>*576)
	.addFluidOutput(<liquid:epichlorohydrin>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineHYSZ2a", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:ph_liquids>*288)
	.addFluidInput(<liquid:sulfuric_acid>*288)
	.addFluidOutput(<liquid:benzenesulfonic_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineHYSZ2b", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:ph_liquids>*288)
	.addFluidInput(<liquid:sulfuricacid>*288)
	.addFluidOutput(<liquid:benzenesulfonic_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineHYSZ2c", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:ph_liquids>*288)
	.addFluidInput(<liquid:sulphuricacid>*288)
	.addFluidOutput(<liquid:benzenesulfonic_acid>*288)
	.build();

	
//
RecipeBuilder.newBuilder("chemmachineHYSZ3", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:benzenesulfonic_acid>*288)
	.addFluidInput(<liquid:sodium_hydroxide_solution>*288)
	.addFluidOutput(<liquid:phenol_liquids>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineHYSZ4", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:bisphenol_a>*576)
	.addFluidInput(<liquid:epichlorohydrin>*1152)
	.addFluidOutput(<liquid:epoxy_resin>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineSFA", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:phenol_liquids>*576)
	.addFluidInput(<liquid:acetone>*288)
	.addFluidOutput(<liquid:bisphenol_a>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineBRJ1a", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:oxygen>*576)
	.addFluidInput(<liquid:liquidethene>*576)
	.addFluidInput(<liquid:acetic_acid>*576)
	.addFluidOutput(<liquid:vinyl_acetate>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineBRJ1b", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:liquidoxygen>*576)
	.addFluidInput(<liquid:liquidethene>*576)
	.addFluidInput(<liquid:acetic_acid>*576)
	.addFluidOutput(<liquid:vinyl_acetate>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineBRJ2", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:vinyl_acetate>*576)
	.addFluidInput(<liquid:astralsorcery.liquidstarlight>*500)
	.addFluidOutput(<liquid:polyvinyl_acetate>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineBRJ3", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addFluidInput(<liquid:polyvinyl_acetate>*576)
	.addFluidInput(<liquid:emulsifier>*720)
	.addFluidOutput(<liquid:white_latex_glue>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRHJ", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:methanol>*576)
	.addFluidInput(<liquid:vinyl_acetate>*1152)
	.addFluidInput(<liquid:astralsorcery.liquidstarlight>*500)
	.addFluidOutput(<liquid:emulsifier>*1152)
	.build();

//
RecipeBuilder.newBuilder("chemmachinephcl", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:ph_liquids>*576)
	.addFluidInput(<liquid:cl2_pure>*576)
	.addFluidOutput(<liquid:chlorobenzene_liquids>*576)
	.addFluidOutput(<liquid:liquidhydrogenchloride>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinemoliquids1a", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:molybdenum_concentrate_slurry>*1728)
	.addFluidInput(<liquid:oxygen>*6048)
	.addFluidOutput(<liquid:crude_molybdenum_trioxide_slurry>*1728)
	.addFluidOutput(<liquid:sulfur_dioxide>*3456)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinemoliquids1b", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:molybdenum_concentrate_slurry>*1728)
	.addFluidInput(<liquid:liquidoxygen>*6048)
	.addFluidOutput(<liquid:crude_molybdenum_trioxide_slurry>*1728)
	.addFluidOutput(<liquid:sulfur_dioxide>*3456)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinemoliquids2", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:molybdenum_concentrate_slurry>*576)
	.addFluidInput(<liquid:ammonia>*1152)
	.addFluidOutput(<liquid:ammonium_molybdate>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinemoliquids3", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:ammonium_molybdate>*576)
	.addFluidInput(<liquid:pyrotheum>*1000)
	.addFluidOutput(<liquid:high_purity_molybdenum_trioxide>*576)
	.addFluidOutput(<liquid:ammonia>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinemoliquids4", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:ammonium_molybdate>*576)
	.addFluidInput(<liquid:liquidhydrogen>*1728)
	.addFluidOutput(<liquid:molybdenum_liquids>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineKCl", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:liquidhydrogenchloride>*576)
	.addFluidInput(<liquid:potassium_hydroxide_solution>*576)
	.addFluidOutput(<liquid:potassium_chloride>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineZnLiquids1", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:molten_zinc>*576)
	.addFluidInput(<liquid:liquidhydrogenchloride>*1152)
	.addFluidOutput(<liquid:zinc_chloride>*576)
	.addFluidOutput(<liquid:liquidhydrogen>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineZnLiquids2", "chemmachine_i",10)
	.addEnergyPerTickInput(1024)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:zinc_chloride>*576)
	.addFluidInput(<liquid:potassium_chloride>*2304)
    .addFluidInput(<liquid:boric_acid>*576)
	.addFluidOutput(<liquid:acidic_zinc_plating_bath>*576)
	.build();