#priority 6006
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
RecipeBuilder.newBuilder("chemmachineRh1", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:crude_rhodium_slurry>*288)
	.addFluidInput(<liquid:potassium_pyrosulfate_fluid>*288)
	.addFluidOutput(<liquid:rhodium_sulfate>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRh2", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:rhodium_sulfate>*288)
	.addFluidInput(<liquid:brine>*288)
	.addFluidInput(<liquid:cl2_pure>*288)
	.addFluidOutput(<liquid:rhodium_chloride>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRh3", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:rhodium_chloride>*288)
	.addFluidInput(<liquid:nitric_acid>*288)
	.addFluidOutput(<liquid:rhodium_nitrate>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRh4", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:rhodium_nitrate>*288)
	.addFluidInput(<liquid:coagulated_purified_water>*1152)
	.addFluidOutput(<liquid:rhodium_filter_cake_slurry>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRh5", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:rhodium_filter_cake_slurry>*288)
	.addFluidInput(<liquid:liquidhydrogenchloride>*288)
	.addFluidOutput(<liquid:rhodium_slurry>*288)
	.addFluidOutput(<liquid:ammonia>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineAquaregia", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:nitric_acid>*144)
    .addFluidInput(<liquid:liquidhydrogenchloride>*432)
	.addFluidOutput(<liquid:aquaregia_liquids>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCH3NH31", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addFluidInput(<liquid:chloroform>*288)
    .addFluidInput(<liquid:ammonia>*1728)
	.addFluidOutput(<liquid:trimethylamine>*288)
	.addFluidOutput(<liquid:ammonium_chloride>*864)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCH3NH32", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addFluidInput(<liquid:trimethylamine>*288)
    .addFluidInput(<liquid:liquidhydrogenchloride>*576)
	.addFluidOutput(<liquid:methylamine>*864)
	.addFluidOutput(<liquid:liquidchlorine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineCa", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:fluorite_water>*1440)
    .addFluidInput(<liquid:astralsorcery.liquidstarlight>*2880)
	.addFluidOutput(<liquid:calcium_matter>*1440)
	.addFluidOutput(<liquid:fluorine>*1440)
	.build();

//
RecipeBuilder.newBuilder("chemmachineEUU", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:ic2uu_matter>*720)
	.addFluidInput(<liquid:amylase_liquids>*720)
	.addFluidOutput(<liquid:enzyme_uu>*720)
	.build();

//
RecipeBuilder.newBuilder("chemmachineK2S2O7a", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:sulfuric_acid>*288)
	.addFluidInput(<liquid:potassium_hydroxide_solution>*288)
	.addFluidInput(<liquid:water>*288)
	.addFluidOutput(<liquid:potassium_pyrosulfate_fluid>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineK2S2O7b", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:sulfuricacid>*288)
	.addFluidInput(<liquid:potassium_hydroxide_solution>*288)
	.addFluidInput(<liquid:water>*288)
	.addFluidOutput(<liquid:potassium_pyrosulfate_fluid>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineK2S2O7c", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:sulphuricacid>*288)
	.addFluidInput(<liquid:potassium_hydroxide_solution>*288)
	.addFluidInput(<liquid:water>*288)
	.addFluidOutput(<liquid:potassium_pyrosulfate_fluid>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineO2F4Ne", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:netherite_liquids>*500)
	.addFluidInput(<liquid:oxygen_difluoride>*100)
	.addFluidOutput(<liquid:fluorine_oxidation_netherite_liquids>*500)
	.build();

//
RecipeBuilder.newBuilder("chemmachinePureWater", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:ic2distilled_water>*1440)
	.addFluidInput(<liquid:aluminium_chloride>*576)
	.addFluidOutput(<liquid:coagulated_purified_water>*1440)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRu1", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:sodium_ruthenate>*288)
	.addFluidInput(<liquid:cl2_pure>*144)
	.addFluidOutput(<liquid:ruthenium_tetroxide>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineRu2", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:ruthenium_tetroxide>*288)
	.addFluidInput(<liquid:liquidhydrogenchloride>*288)
	.addFluidOutput(<liquid:ruthenium_slurry>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachinech2f2", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:anmony_v_chlorine>*1000)
	.addFluidInput(<liquid:chloroform>*1000)
	.addFluidInput(<liquid:hydrofluoric_acid>*1000)
	.addFluidOutput(<liquid:tetrafluoroethylene>*1000)
	.build();

//
RecipeBuilder.newBuilder("chemmachinechcl3", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:cl2_pure>*432)
	.addFluidInput(<liquid:methane_fluid>*288)
	.addFluidOutput(<liquid:chloroform>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachinegoldsolution", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:gold>*720)
    .addFluidInput(<liquid:aquaregia_liquids>*360)
	.addFluidOutput(<liquid:gold_solution>*288)
	.addFluidOutput(<liquid:nitric_oxide>*72)
	.build();

//
RecipeBuilder.newBuilder("chemmachinepph", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:ph_liquids>*576)
	.addFluidInput(<liquid:liquidhydrogen>*288)
	.addFluidInput(<liquid:methanol>*1152)
	.addFluidOutput(<liquid:p_ph_liquids>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachinesbcl3", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:cl2_pure>*432)
	.addFluidInput(<liquid:stibium_matter>*288)
	.addFluidOutput(<liquid:anmony_iii_chlorine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachinesbcl5", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:cl2_pure>*144)
	.addFluidInput(<liquid:anmony_iii_chlorine>*144)
	.addFluidOutput(<liquid:anmony_v_chlorine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachinesuper", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:ic2biomass>*200)
	.addFluidInput(<liquid:methane_fluid>*200)
	.addFluidOutput(<liquid:gold_extract>*10)
	.build();

//
RecipeBuilder.newBuilder("chemmachineK2Cr2O71a", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:chromium_oxide_slurry>*666)
	.addFluidInput(<liquid:sodium_hydroxide_solution>*3456)
	.addFluidInput(<liquid:oxygen>*1296)
	.addFluidOutput(<liquid:sodium_chromate>*1728)
	.build();

//
RecipeBuilder.newBuilder("chemmachineK2Cr2O71b", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:chromium_oxide_slurry>*666)
	.addFluidInput(<liquid:sodium_hydroxide_solution>*3456)
	.addFluidInput(<liquid:liquidoxygen>*1296)
	.addFluidOutput(<liquid:sodium_chromate>*1728)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineK2Cr2O72a", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:sodium_chromate>*1152)
	.addFluidInput(<liquid:potassium_hydroxide_solution>*1152)
	.addFluidInput(<liquid:sulfuric_acid>*576)
	.addFluidOutput(<liquid:potassium_dichromate>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineK2Cr2O72b", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:sodium_chromate>*1152)
	.addFluidInput(<liquid:potassium_hydroxide_solution>*1152)
	.addFluidInput(<liquid:sulfuricacid>*576)
	.addFluidOutput(<liquid:potassium_dichromate>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineK2Cr2O72c", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:sodium_chromate>*1152)
	.addFluidInput(<liquid:potassium_hydroxide_solution>*1152)
	.addFluidInput(<liquid:sulphuricacid>*576)
	.addFluidOutput(<liquid:potassium_dichromate>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineK2Cr2O73a", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:potassium_dichromate>*1152)
	.addFluidInput(<liquid:sulfuric_acid>*1152)
	.addFluidOutput(<liquid:acid_potassium_dichromate>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineK2Cr2O73b", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:potassium_dichromate>*1152)
	.addFluidInput(<liquid:sulfuricacid>*1152)
	.addFluidOutput(<liquid:acid_potassium_dichromate>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineK2Cr2O73c", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:potassium_dichromate>*1152)
	.addFluidInput(<liquid:sulphuricacid>*1152)
	.addFluidOutput(<liquid:acid_potassium_dichromate>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinephph1", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:p_ph_liquids>*1152)
	.addFluidInput(<liquid:astralsorcery.liquidstarlight>*666)
	.addFluidOutput(<liquid:o_xylene>*1152)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinephph2a", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:o_xylene>*576)
	.addFluidInput(<liquid:acid_potassium_dichromate>*576)
	.addFluidInput(<liquid:oxygen>*3456)
	.addFluidOutput(<liquid:phthalic_acid>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinephph2b", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:o_xylene>*576)
	.addFluidInput(<liquid:acid_potassium_dichromate>*576)
	.addFluidInput(<liquid:liquidoxygen>*3456)
	.addFluidOutput(<liquid:phthalic_acid>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinevliquids1", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:vanadyl_sulfate>*576)
	.addFluidInput(<liquid:sodium_hydroxide_solution>*576)
	.addFluidOutput(<liquid:neutral_vanadyl_sulfate>*576)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinevliquids2", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:neutral_vanadyl_sulfate>*576)
	.addFluidInput(<liquid:ammonia>*1152)
	.addFluidOutput(<liquid:ammonium_metavanadate>*1152)
	.addFluidOutput(<liquid:sulfuric_acid>*864)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinevliquids3", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:ammonium_metavanadate>*1728)
	.addFluidInput(<liquid:pyrotheum>*2000)
	.addFluidOutput(<liquid:ammonia>*1728)
	.addFluidOutput(<liquid:vanadium_pentoxide>*864)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinevliquids4", "chemmachine_ii",10)
	.addEnergyPerTickInput(4096)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:vanadium_pentoxide>*864)
	.addFluidInput(<liquid:aluminum>*2880)
	.addFluidOutput(<liquid:vanadium_liquids>*1728)
	.addFluidOutput(<liquid:alumina>*1440)
	.build();
	
