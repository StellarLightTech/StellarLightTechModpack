#priority 5501
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.oredict.IOreDictEntry;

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
RecipeBuilder.newBuilder("mainassemblylinePlugin1", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<contenttweaker:plusin_speed>*1)
	.addItemInput(<nuclearcraft:upgrade>*64)
	.addItemInput(<teslacorelib:speed_tier2>*64)
	.addItemInput(<mekanism:speedupgrade>*8)
        .addItemOutput(<contenttweaker:plugin_a>*1)
	.build();
	
//
RecipeBuilder.newBuilder("mainassemblylinePlugin2", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<contenttweaker:plugin_a>*1)
	.addItemInput(<nuclearcraft:upgrade>*64)
	.addItemInput(<teslacorelib:speed_tier2>*64)
	.addItemInput(<mekanism:speedupgrade>*8)
        .addItemOutput(<contenttweaker:plugin_b>*1)
	.build();
	
//
RecipeBuilder.newBuilder("mainassemblylinePlugin3", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<contenttweaker:plugin_b>*1)
	.addItemInput(<nuclearcraft:upgrade>*64)
	.addItemInput(<teslacorelib:speed_tier2>*64)
	.addItemInput(<mekanism:speedupgrade>*8)
        .addItemOutput(<contenttweaker:plugin_c>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblylinePlugin4", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<contenttweaker:plugin_c>*1)
	.addItemInput(<nuclearcraft:upgrade>*64)
	.addItemInput(<teslacorelib:speed_tier2>*64)
	.addItemInput(<mekanism:speedupgrade>*8)
        .addItemOutput(<contenttweaker:plugin_d>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblylinePlugin5", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<contenttweaker:plugin_d>*1)
	.addItemInput(<nuclearcraft:upgrade>*64)
	.addItemInput(<teslacorelib:speed_tier2>*64)
	.addItemInput(<mekanism:speedupgrade>*8)
        .addItemOutput(<contenttweaker:plugin_e>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblyline1", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<appliedenergistics2:material:16>*64)
	.addItemInput(<appliedenergistics2:material:23>*64)
	.addItemInput(<contenttweaker:polybenzimidazole_ingot>*48)
	.addItemInput(<contenttweaker:bedrock_magnetic_shaft_ingot>*4)
	.addItemInput(<contenttweaker:corrosion_resistant_crystal>*2)
	.addItemInput(<contenttweaker:floppy_disk>*2)
        .addItemOutput(<contenttweaker:base_main>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblyline2", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<appliedenergistics2:material:16>*64)
	.addItemInput(<appliedenergistics2:material:23>*64)
	.addItemInput(<contenttweaker:polybenzimidazole_ingot>*48)
	.addItemInput(<contenttweaker:hyper_transit_metal_ingot>*4)
	.addItemInput(<contenttweaker:corrosion_resistant_crystal>*2)
	.addItemInput(<contenttweaker:floppy_disk>*2)
        .addItemOutput(<contenttweaker:quantum_main>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblyline3", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<appliedenergistics2:material:16>*64)
	.addItemInput(<appliedenergistics2:material:23>*64)
	.addItemInput(<contenttweaker:polybenzimidazole_ingot>*48)
	.addItemInput(<stlpigmod:tentacle_copper>*4)
	.addItemInput(<contenttweaker:corrosion_resistant_crystal>*2)
	.addItemInput(<contenttweaker:floppy_disk>*2)
        .addItemOutput(<contenttweaker:bio_main>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblyline4", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<appliedenergistics2:material:16>*64)
	.addItemInput(<appliedenergistics2:material:23>*64)
	.addItemInput(<contenttweaker:polybenzimidazole_ingot>*48)
	.addItemInput(<contenttweaker:zero_metal>*4)
	.addItemInput(<contenttweaker:corrosion_resistant_crystal>*2)
	.addItemInput(<contenttweaker:floppy_disk>*2)
        .addItemOutput(<contenttweaker:zero_main>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblyline5", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<appliedenergistics2:material:16>*64)
	.addItemInput(<appliedenergistics2:material:23>*64)
	.addItemInput(<contenttweaker:polybenzimidazole_ingot>*48)
	.addItemInput(<ore:finalMagicmatter>*4)
	.addItemInput(<contenttweaker:corrosion_resistant_crystal>*2)
	.addItemInput(<contenttweaker:floppy_disk>*2)
        .addItemOutput(<contenttweaker:arcana_main>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblyline6", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<appliedenergistics2:material:16>*64)
	.addItemInput(<appliedenergistics2:material:23>*64)
	.addItemInput(<contenttweaker:polybenzimidazole_ingot>*48)
	.addItemInput(<contenttweaker:rainbow_metal_super>*4)
	.addItemInput(<contenttweaker:corrosion_resistant_crystal>*2)
	.addItemInput(<contenttweaker:floppy_disk>*2)
        .addItemOutput(<contenttweaker:colorful_main>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblyline7", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<appliedenergistics2:material:16>*64)
	.addItemInput(<appliedenergistics2:material:23>*64)
	.addItemInput(<contenttweaker:polybenzimidazole_ingot>*48)
	.addItemInput(<contenttweaker:timekeeping_metal>*4)
	.addItemInput(<contenttweaker:corrosion_resistant_crystal>*2)
	.addItemInput(<contenttweaker:floppy_disk>*2)
        .addItemOutput(<contenttweaker:cesium_main>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblyline8", "mainassemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<appliedenergistics2:material:16>*64)
	.addItemInput(<appliedenergistics2:material:23>*64)
	.addItemInput(<contenttweaker:polybenzimidazole_ingot>*48)
	.addItemInput(<contenttweaker:end_constrained_nebulium_ingot>*4)
	.addItemInput(<contenttweaker:corrosion_resistant_crystal>*2)
	.addItemInput(<contenttweaker:floppy_disk>*2)
        .addItemOutput(<contenttweaker:crystal_main>*1)
	.build();
	
//
RecipeBuilder.newBuilder("mainassemblylineChip1", "mainassemblyline",50)
	.addEnergyPerTickInput(2100000000)
	.addItemInput(<contenttweaker:iodinated_chip_set>*20)
	.addItemInput(<contenttweaker:rainbow_metal_super>*16)
	.addItemInput(<contenttweaker:metastable_oganesson_ingot>*16)
	.addItemInput(<contenttweaker:floppy_disk>*4)
	.addItemInput(<stlpigmod:timer_circuit_group>*1)
        .addItemOutput(<contenttweaker:aoa_upgrade_a>*1)
	.build();
	
//
RecipeBuilder.newBuilder("mainassemblylineChip2", "mainassemblyline",50)
	.addEnergyPerTickInput(2100000000)
	.addItemInput(<contenttweaker:iodinated_chip_set>*40)
	.addItemInput(<stlpigmod:celestial_ruthenium>*16)
	.addItemInput(<stlpigmod:chromatic_glass_ingot>*16)
	.addItemInput(<contenttweaker:floppy_disk>*4)
	.addItemInput(<stlpigmod:decay_circuit_group>*1)
        .addItemOutput(<contenttweaker:aoa_upgrade_b>*1)
	.build();
	
//
RecipeBuilder.newBuilder("mainassemblylineChip3", "mainassemblyline",50)
	.addEnergyPerTickInput(2100000000)
	.addItemInput(<contenttweaker:iodinated_chip_set>*60)
	.addItemInput(<stlpigmod:hyper_crystallized_alloy>*16)
	.addItemInput(<stlpigmod:sweetener_crystal_ingot>*16)
	.addItemInput(<contenttweaker:floppy_disk>*4)
	.addItemInput(<stlpigmod:wetware_circuit_group>*1)
        .addItemOutput(<contenttweaker:aoa_upgrade_c>*1)
	.build();

//
RecipeBuilder.newBuilder("mainassemblylineSLAM", "mainassemblyline",50)
	.addEnergyPerTickInput(2100000000)
	.addItemInput(<stlpigmod:slam_core>*64)
	.addItemInput(<stlpigmod:slam_core>*64)
	.addItemInput(<stlpigmod:slam_core>*64)
	.addItemInput(<stlpigmod:slam_core>*17)
	.addItemInput(<stlpigmod:super_corrosion_resistance_machine_frame>*32)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*64)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*64)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*64)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*64)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*64)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*64)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*64)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*64)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*64)
	.addItemInput(<stlpigmod:antimatter_shield_matrix>*24)
	.addItemInput(<stlpigmod:hyper_rigid_framework>*64)
	.addItemInput(<stlpigmod:hyper_rigid_framework>*52)
	.addItemInput(<stlpigmod:lagrange_shell>*64)
	.addItemInput(<stlpigmod:lagrange_shell>*64)
	.addItemInput(<stlpigmod:lagrange_shell>*64)
        .addItemOutput(<stlpigmod:mini_slam_module>*1)
	.build();