#priority 6005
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
RecipeBuilder.newBuilder("chemmachine5021a", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:methane_fluid>*576)
	.addFluidInput(<liquid:ammonia>*576)
	.addFluidInput(<liquid:oxygen>*864)
	.addFluidOutput(<liquid:hydrogen_cyanide>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachine5021b", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:methane_fluid>*576)
	.addFluidInput(<liquid:ammonia>*576)
	.addFluidInput(<liquid:liquidoxygen>*864)
	.addFluidOutput(<liquid:hydrogen_cyanide>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachine5022", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:hydrogen_cyanide>*576)
	.addFluidInput(<liquid:sodium_hydroxide_solution>*576)
	.addFluidOutput(<liquid:sodium_cyanide>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachine5023", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:acetic_acid>*576)
	.addFluidInput(<liquid:cl2_pure>*576)
	.addFluidOutput(<liquid:monochloroacetic_acid>*576)
	.addFluidOutput(<liquid:liquidhydrogenchloride>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachine5024", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:monochloroacetic_acid>*576)
	.addFluidInput(<liquid:sodium_cyanide>*576)
	.addFluidOutput(<liquid:cyanoacetic_acid>*576)
	.addFluidOutput(<liquid:brine>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachine5025", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:cyanoacetic_acid>*576)
	.addFluidInput(<liquid:ethanol>*576)
	.addFluidOutput(<liquid:ethyl_cyanoacetate>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachine5026", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:ethyl_cyanoacetate>*576)
	.addFluidInput(<liquid:formaldehyde>*576)
	.addFluidOutput(<liquid:super_glue_502>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineGly", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addFluidInput(<liquid:glutamic_acid>*720)
    .addFluidInput(<liquid:astralsorcery.liquidstarlight>*2880)
	.addFluidOutput(<liquid:glycine_acid>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachineYD1", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addFluidInput(<liquid:glutamic_acid>*288)
    .addFluidInput(<liquid:benzaldehyde>*288)
	.addFluidOutput(<liquid:phenylacetaldehyde>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineYD2", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addFluidInput(<liquid:phenylacetaldehyde>*288)
    .addFluidInput(<liquid:ammonia>*288)
	.addFluidOutput(<liquid:indole_liquids>*288)
	.addFluidOutput(<liquid:methane_fluid>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineanq2", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:anthraquinone_fluid>*720)
	.addFluidInput(<liquid:liquidethene>*720)
	.addFluidOutput(<liquid:ethylanthraquinone_fluid>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachineanqa", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:anthracene_fluid>*720)
	.addFluidInput(<liquid:oxygen>*720)
	.addFluidOutput(<liquid:anthraquinone_fluid>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachineanqb", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:anthracene_fluid>*720)
	.addFluidInput(<liquid:liquidoxygen>*720)
	.addFluidOutput(<liquid:anthraquinone_fluid>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachineanqh", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:ethylanthraquinone_fluid>*720)
	.addFluidInput(<liquid:liquidhydrogen>*720)
	.addFluidOutput(<liquid:ethylanthraquinone_h_fluid>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachineh2o2a", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:ethylanthraquinone_h_fluid>*720)
	.addFluidInput(<liquid:oxygen>*720)
	.addFluidOutput(<liquid:ethylanthraquinone_fluid>*360)
	.addFluidOutput(<liquid:hydrogen_peroxide_fluid>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachineh2o2b", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:ethylanthraquinone_h_fluid>*720)
	.addFluidInput(<liquid:liquidoxygen>*720)
	.addFluidOutput(<liquid:ethylanthraquinone_fluid>*360)
	.addFluidOutput(<liquid:hydrogen_peroxide_fluid>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachinehno3", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:nitrogen_dioxide>*432)
	.addFluidInput(<liquid:fluorite_water>*720)
	.addFluidOutput(<liquid:nitric_acid>*288)
	.addFluidOutput(<liquid:nitric_oxide>*144)
	.build();

//
RecipeBuilder.newBuilder("chemmachinekevlar", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:terephthaloyl_chloride>*2880)
	.addFluidInput(<liquid:p_phenylenediamine>*2880)
	.addFluidOutput(<liquid:containing_kevlar_solution>*144)
	.build();

//
RecipeBuilder.newBuilder("chemmachinephclke", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:p_phthalic_acid>*1440)
	.addFluidInput(<liquid:thionyl_chloride>*1440)
	.addFluidOutput(<liquid:terephthaloyl_chloride>*720)
	.addFluidOutput(<liquid:liquidhydrogenchloride>*720)
	.addFluidOutput(<liquid:sulfur_dioxide>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachinephnh32", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:p_phthalic_acid>*1440)
	.addFluidInput(<liquid:astralsorcery.liquidstarlight>*144)
	.addFluidInput(<liquid:ammonia>*2880)
	.addFluidOutput(<liquid:p_phenylenediamine>*1440)
	.build();

//
RecipeBuilder.newBuilder("chemmachinephno2", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:nitric_acid>*720)
	.addFluidInput(<liquid:ph_liquids>*720)
	.addFluidOutput(<liquid:nitrobenzene_fluid>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachinesbf5", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:fluorine>*720)
    .addFluidInput(<liquid:anmony_v_chlorine>*288)
	.addFluidOutput(<liquid:anmony_v_luoride>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachinesbf5add", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:anmony_v_luoride>*432)
    .addFluidInput(<liquid:stellar_colloid>*720)
	.addFluidOutput(<liquid:concentrated_anmony>*144)
	.build();

//
RecipeBuilder.newBuilder("chemmachinesocl2a", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:cl2_pure>*1440)
	.addFluidInput(<liquid:sulfur_dichloride>*1440)
	.addFluidInput(<liquid:liquidsulfurdioxide>*1440)
	.addFluidOutput(<liquid:thionyl_chloride>*2880)
	.build();

	
//
RecipeBuilder.newBuilder("chemmachinePBI1", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:nitric_acid>*1152)
	.addFluidInput(<liquid:chlorobenzene_liquids>*576)
	.addFluidOutput(<liquid:l2_nitrochlorobenzene>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinePBI2", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:l2_nitrochlorobenzene>*1152)
	.addFluidInput(<liquid:copper>*288)
	.addFluidOutput(<liquid:l3_3_dichlorobenzidine>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinePBI3", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:l3_3_dichlorobenzidine>*576)
	.addFluidInput(<liquid:ammonia>*1152)
	.addFluidOutput(<liquid:l3_3_diaminobenzidine>*576)
	.addFluidOutput(<liquid:liquidhydrogenchloride>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinePBI4a", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:phenol_liquids>*1152)
	.addFluidInput(<liquid:sulfuric_acid>*576)
	.addFluidInput(<liquid:phthalic_acid>*576)
	.addFluidOutput(<liquid:diphenyl_isophthalate>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinePBI4b", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:phenol_liquids>*1152)
	.addFluidInput(<liquid:sulfuricacid>*576)
	.addFluidInput(<liquid:phthalic_acid>*576)
	.addFluidOutput(<liquid:diphenyl_isophthalate>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinePBI4c", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:phenol_liquids>*1152)
	.addFluidInput(<liquid:sulphuricacid>*576)
	.addFluidInput(<liquid:phthalic_acid>*576)
	.addFluidOutput(<liquid:diphenyl_isophthalate>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachinePBI5", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:diphenyl_isophthalate>*576)
	.addFluidInput(<liquid:l3_3_diaminobenzidine>*576)
	.addFluidOutput(<liquid:pbi_liquids>*576)
	.addFluidOutput(<liquid:phenol_liquids>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineYKL1", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:hydrogen_cyanide>*144)
	.addFluidInput(<liquid:acetone>*144)
	.addFluidOutput(<liquid:acetone_cyanohydrin>*144)
	.build();

//
RecipeBuilder.newBuilder("chemmachineYKL2a", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:acetone_cyanohydrin>*144)
	.addFluidInput(<liquid:sulfuric_acid>*144)
	.addFluidOutput(<liquid:methacrylamide_sulfate>*144)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineYKL2b", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:acetone_cyanohydrin>*144)
	.addFluidInput(<liquid:sulfuricacid>*144)
	.addFluidOutput(<liquid:methacrylamide_sulfate>*144)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineYKL2c", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:acetone_cyanohydrin>*144)
	.addFluidInput(<liquid:sulphuricacid>*144)
	.addFluidOutput(<liquid:methacrylamide_sulfate>*144)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineYKL3", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:methacrylamide_sulfate>*288)
	.addFluidInput(<liquid:astralsorcery.liquidstarlight>*288)
	.addFluidOutput(<liquid:methacrylic_acid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineYKL4", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:methacrylic_acid>*144)
	.addFluidInput(<liquid:methanol>*144)
	.addFluidOutput(<liquid:mma_crude>*144)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineYKL5", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:mma_crude>*576)
	.addFluidInput(<liquid:stellar_colloid>*150)
	.addFluidOutput(<liquid:pmma_liquid>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineLFWpre1", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:plantoil>*864)
	.addFluidInput(<liquid:sodium_hydroxide_solution>*576)
	.addFluidOutput(<liquid:saponified_soap_base>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineLFW2prea", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:saponified_soap_base>*1152)
	.addFluidInput(<liquid:sulfuric_acid>*576)
	.addFluidOutput(<liquid:crude_fatty_acid>*864)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineLFW2preb", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:saponified_soap_base>*1152)
	.addFluidInput(<liquid:sulfuricacid>*576)
	.addFluidOutput(<liquid:crude_fatty_acid>*864)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineLFW2prec", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:saponified_soap_base>*1152)
	.addFluidInput(<liquid:sulphuricacid>*576)
	.addFluidOutput(<liquid:crude_fatty_acid>*864)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineLFWpre3", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:crude_fatty_acid>*864)
	.addFluidInput(<liquid:ethanol>*576)
	.addFluidInput(<liquid:chloroform>*288)
	.addFluidOutput(<liquid:fatty_acid_stock>*864)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineLFW1", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:ammonia>*864)
	.addFluidInput(<liquid:fatty_acid_stock>*576)
	.addFluidInput(<liquid:ethanol>*576)
	.addFluidOutput(<liquid:polyamide_intermediate>*864)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineLFW2", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:polyamide_intermediate>*864)
	.addFluidInput(<liquid:ph_liquids>*576)
	.addFluidInput(<liquid:ethanol>*288)
	.addFluidOutput(<liquid:epoxy_curing_agent>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineLFW3", "chemmachine_iii",10)
	.addEnergyPerTickInput(16384)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:epoxy_curing_agent>*1152)
	.addFluidInput(<liquid:acetone>*576)
	.addFluidInput(<liquid:phenol_liquids>*288)
	.addFluidOutput(<liquid:aviation_epoxy_toughened_resin>*576)
	.build();
