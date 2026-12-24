#priority 6003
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
RecipeBuilder.newBuilder("chemmachineNvGly", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:glycine_acid>*288)
	.addFluidInput(<liquid:nv_liquids>*288)
	.addFluidOutput(<liquid:nv_glycine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvIsoGly", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:fusion_catalyzer>*2)
	.addFluidOutput(<liquid:nv_different_glycine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvalanine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*576)
	.addFluidInput(<liquid:nv_alaninase>*1440)
	.addFluidOutput(<liquid:nv_alanine>*288)
	.addFluidOutput(<liquid:methylamine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvarginine_acid", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:nv_glutamic_acid>*288)
	.addFluidInput(<liquid:urea_liquids>*288)
	.addFluidOutput(<liquid:nv_arginine_acid>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvasparagine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:nv_aspartic_acid>*288)
	.addFluidOutput(<liquid:nv_asparagine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvaspartic_acid", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*576)
	.addFluidInput(<liquid:carbon_dioxide>*288)
	.addFluidOutput(<liquid:nv_aspartic_acid>*288)
	.addFluidOutput(<liquid:methylamine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvcysteine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:hydrogen_sulfide>*288)
	.addFluidOutput(<liquid:nv_cysteine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvglutamic_acid", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_different_glycine>*864)
	.addFluidInput(<liquid:nv_glutamate>*1440)
	.addFluidOutput(<liquid:nv_glutamic_acid>*288)
	.addFluidOutput(<liquid:methylamine>*576)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvglutamine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*864)
	.addFluidInput(<liquid:nv_glutamic_acid>*288)
	.addFluidOutput(<liquid:nv_glutamine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvhistidine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*576)
	.addFluidInput(<liquid:imidazole>*288)
	.addFluidOutput(<liquid:nv_histidine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvisoleucine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_different_glycine>*288)
	.addFluidInput(<liquid:nv_leucine>*288)
	.addFluidOutput(<liquid:nv_isoleucine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvl_cystine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_cysteine>*576)
	.addFluidInput(<liquid:nv_caspases>*1440)
	.addFluidOutput(<liquid:nv_l_cystine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvleucine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:nv_alanine>*576)
	.addFluidInput(<liquid:nv_leucinase>*1440)
	.addFluidOutput(<liquid:nv_leucine>*288)
	.addFluidOutput(<liquid:methylamine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvlysine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*864)
	.addFluidInput(<liquid:methylamine>*288)
	.addFluidOutput(<liquid:nv_lysine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvmethionine_acid", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addFluidInput(<liquid:nv_cysteine>*288)
	.addFluidInput(<liquid:methyliodide_liquids>*288)
	.addFluidOutput(<liquid:nv_methionine_acid>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvphenylalanine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:benzaldehyde>*288)
	.addFluidOutput(<liquid:nv_phenylalanine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvproline", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:nv_prolinase>*1440)
	.addFluidOutput(<liquid:nv_proline>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvserine", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:formaldehyde>*288)
	.addFluidOutput(<liquid:nv_serine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvthreonine_acid", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:nv_serine>*288)
	.addFluidInput(<liquid:acetaldehyde>*288)
	.addFluidOutput(<liquid:nv_threonine_acid>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvtryptophan", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_glycine>*576)
	.addFluidInput(<liquid:indole_liquids>*288)
	.addFluidOutput(<liquid:nv_tryptophan>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvtyrosinea", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_phenylalanine>*288)
	.addFluidInput(<liquid:oxygen>*288)
	.addFluidOutput(<liquid:nv_tyrosine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvtyrosineb", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:nv_phenylalanine>*288)
	.addFluidInput(<liquid:liquidoxygen>*288)
	.addFluidOutput(<liquid:nv_tyrosine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineNvvaline", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:18>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
	.addFluidInput(<liquid:nv_glycine>*288)
	.addFluidInput(<liquid:nv_alanine>*288)
	.addFluidInput(<liquid:nv_valinase>*1440)
	.addFluidOutput(<liquid:nv_valine>*288)
	.build();

//
RecipeBuilder.newBuilder("chemmachineXene", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:20>*1).setChance(0.0)
    .addFluidInput(<liquid:passivated_xenoxene>*1000)
    .addFluidInput(<liquid:gold_extract>*50)
	.addFluidOutput(<liquid:xenoxene>*360)
	.addFluidOutput(<liquid:light_radox>*300)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachineOg", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:16>*1).setChance(0.0)
	.addItemInput(<nuclearcraft:chemical_reactor_idle>*1).setChance(0.0)
    .addFluidInput(<liquid:molten_enriched_silicate_naquadah_alloy>*576)
    .addFluidInput(<liquid:oganesson>*1000)
    .addFluidInput(<liquid:fusion_catalyzer>*1)
	.addFluidOutput(<liquid:metastable_oganesson>*288)
	.build();
	
//
RecipeBuilder.newBuilder("chemmachinedepacs", "chemmachine_v",10)
	.addEnergyPerTickInput(262144)
	.addItemInput(<appliedenergistics2:material:17>*1).setChance(0.0)
    .addFluidInput(<liquid:prismatic_acid_cesium>*288)
    .addFluidInput(<liquid:astralsorcery.liquidstarlight>*1440)
	.addFluidOutput(<liquid:cesium_matter>*288)
	.addFluidOutput(<liquid:prismatic_acid>*288)
	.build();


