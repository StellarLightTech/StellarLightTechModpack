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
RecipeBuilder.newBuilder("assemblyline1", "assemblyline",250)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<nuclearcraft:active_cooler>*32)
        .addItemInput(<nuclearcraft:part:3>*36)
        .addItemInput(<mekanism:machineblock2:2>*8)
        .addItemInput(<nuclearcraft:chemical_reactor_idle>*16)
        .addItemInput(<mets:living_circuit>*4)
        .addItemInput(<ic2:te:24>*32)
        .addItemInput(<nuclearcraft:part:12>*24)
        .addItemInput(<nuclearcraft:fusion_connector>*4)
        .addItemInput(<mets:te:33>*12)
	.addItemOutput(<nuclearcraft:fusion_core>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline2", "assemblyline",250)
	.addEnergyPerTickInput(512000)
        .addItemInput(<nuclearcraft:active_cooler>*8)
        .addItemInput(<nuclearcraft:fission_block>*12)
        .addItemInput(<mets:super_circuit>*2)
        .addItemInput(<nuclearcraft:chemical_reactor_idle>*8)
        .addItemInput(<nuclearcraft:part:2>*12)
        .addItemInput(<enderio:item_material:1>*32)
	.addItemOutput(<nuclearcraft:fission_controller_new_fixed>*1)
	.build();


//
RecipeBuilder.newBuilder("assemblyline3", "assemblyline",50)
	.addEnergyPerTickInput(512000)
        .addItemInput(<nuclearcraft:alloy:1>*8)
        .addItemInput(<nuclearcraft:part>*32)
	.addItemOutput(<nuclearcraft:fission_block>*4)
	.build();

//
RecipeBuilder.newBuilder("assemblyline4", "assemblyline",50)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<nuclearcraft:part:7>*4)
        .addItemInput(<nuclearcraft:part:9>*6)
        .addItemInput(<nuclearcraft:part:1>*12)
        .addItemInput(<mets:super_circuit>*8)
	.addItemOutput(<nuclearcraft:fusion_connector>*2)
	.build();

//
RecipeBuilder.newBuilder("assemblyline5", "assemblyline",40)
	.addEnergyPerTickInput(512000)
        .addItemInput(<contenttweaker:crystal_circuit>*56)
        .addItemInput(<mets:field_generator>*16)
        .addItemInput(<mekanism:basicblock>*64)
        .addItemInput(<stlpigmod:aluminum_honeycomb_ingot>*8)
	.addItemOutput(<mekanismgenerators:generator:10>*2)
	.build();


//
RecipeBuilder.newBuilder("assemblyline6", "assemblyline",20)
	.addEnergyPerTickInput(2560000)
        .addItemInput(<mets:super_iridium_blade>*64)
        .addItemInput(<mets:super_iridium_blade>*64)
        .addItemInput(<mets:super_iridium_blade>*20)
        .addItemInput(<stlpigmod:timer_circuit_group>*8)
	.addItemOutput(<mekanismgenerators:turbineblade>*2)
	.build();

//
RecipeBuilder.newBuilder("assemblyline7", "assemblyline",200)
	.addEnergyPerTickInput(7680000)
        .addItemInput(<mekanismgenerators:generator:10>*64)
        .addItemInput(<mets:super_circuit>*20)
        .addItemInput(<contenttweaker:x_circuit>*48)
        .addItemInput(<contenttweaker:timekeeping_metal>*8)
	.addItemOutput(<mekanismgenerators:generator:7>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline8", "assemblyline",200)
	.addEnergyPerTickInput(768000)
        .addItemInput(<advanced_solar_panels:machines:4>*1)
        .addItemInput(<avaritia:resource:3>*15)
	.addItemOutput(<contenttweaker:super_solar_core>*12)
	.build();

//
RecipeBuilder.newBuilder("assemblyline9", "assemblyline",100)
	.addEnergyPerTickInput(819200)
        .addItemInput(<stlpigmod:circuit_group>*4)
        .addItemInput(<stlpigmod:rare_metals_forge_coil>*6)
        .addItemInput(<stlpigmod:rare_metals_forge_frame>*2)
        .addItemInput(<contenttweaker:chemcore>*1)
	.addItemOutput(<stlpigmod:rare_metals_forge_core>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline10", "assemblyline",200)
	.addEnergyPerTickInput(81920000)
        .addItemInput(<stlpigmod:advanced_circuit_group>*1)
        .addItemInput(<stlpigmod:corrosion_resistance_machine_frame>*30)
        .addItemInput(<contenttweaker:storage_component_physical_max>*2)
        .addItemInput(<extraplanets:wafer:2>*40)
        .addItemInput(<stlpigmod:br_alloy>*64)
        .addItemInput(<stlpigmod:br_alloy>*64)
        .addItemInput(<stlpigmod:br_alloy>*64)
        .addItemInput(<stlpigmod:br_alloy>*64)
        .addItemInput(<stlpigmod:tombarthite_pane>*64)
        .addItemInput(<stlpigmod:tombarthite_pane>*64)
        .addItemInput(<stlpigmod:tombarthite_pane>*64)
        .addItemInput(<stlpigmod:tombarthite_pane>*64)
	.addItemOutput(<contenttweaker:corrosion_resistant_crystal>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline11", "assemblyline",200)
	.addEnergyPerTickInput(10240000)
        .addItemInput(<draconicadditions:chaotic_energy_core>*1)
        .addItemInput(<stlpigmod:singularity_circuit>*1)
        .addItemInput(<draconicevolution:chaos_shard>*4)
	.addItemOutput(<stellarlightresurrection:reactor_component:5>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline12", "assemblyline",10)
	.addEnergyPerTickInput(2000000)
        .addItemInput(<minecraft:dye>*64)
        .addItemInput(<minecraft:dye:1>*64)
        .addItemInput(<minecraft:dye:2>*64)
	.addItemInput(<minecraft:dye:3>*64)
        .addItemInput(<minecraft:dye:4>*64)
        .addItemInput(<minecraft:dye:5>*64)
        .addItemInput(<minecraft:dye:6>*64)
	.addItemInput(<minecraft:dye:7>*64)
        .addItemInput(<minecraft:dye:8>*64)
        .addItemInput(<minecraft:dye:9>*64)
        .addItemInput(<minecraft:dye:10>*64)
	.addItemInput(<minecraft:dye:11>*64)
        .addItemInput(<minecraft:dye:12>*64)
        .addItemInput(<minecraft:dye:13>*64)
        .addItemInput(<minecraft:dye:14>*64)
        .addItemInput(<minecraft:dye:15>*64)
	.addItemOutput(<contenttweaker:colorful_dye>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline13", "assemblyline",850)
	.addEnergyPerTickInput(51200000)
        .addItemInput(<enderio:block_alloy_endergy:3>*8)
        .addItemInput(<moreplates:stellar_alloy_gear>*5)
        .addItemInput(<advanced_solar_panels:crafting:9>*64)
        .addItemInput(<mets:superconducting_cable>*64)
        .addItemInput(<enderio:item_endergy_conduit:11>*12)
        .addItemInput(<mets:field_generator>*32)
        .addItemInput(<avaritia:singularity:14>*1)
        .addItemInput(<stlpigmod:singularity_circuit_group>*1)
	.addItemOutput(<stellarlight:star_fusion>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline14", "assemblyline",185)
	.addEnergyPerTickInput(20480000)
        .addItemInput(<environmentaltech:mica>*12)
        .addItemInput(<contenttweaker:core5>*7)
        .addItemInput(<galacticraftplanets:mars:8>*20)
        .addItemInput(<ic2:resource:13>*64)
        .addItemInput(<environmentaltech:diode>*1)
        .addItemInput(<environmentaltech:ionite>*15)
        .addItemInput(<avaritia:singularity:2>*1)
        .addItemInput(<environmentaltech:laser_lens>*1)
        .addItemInput(<contenttweaker:latex_plate>*60)
        .addItemInput(<mets:living_circuit>*2)
	.addItemOutput(<environmentaltech:void_ore_miner_cont_5>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline15", "assemblyline",185)
	.addEnergyPerTickInput(51960000)
        .addItemInput(<environmentaltech:mica>*12)
        .addItemInput(<contenttweaker:core6>*7)
        .addItemInput(<galacticraftplanets:mars:8>*20)
        .addItemInput(<ic2:resource:13>*64)
        .addItemInput(<environmentaltech:void_ore_miner_cont_5>*1)
        .addItemInput(<environmentaltech:aethium>*15)
        .addItemInput(<avaritia:singularity:2>*1)
        .addItemInput(<environmentaltech:laser_lens>*1)
        .addItemInput(<contenttweaker:latex_plate>*60)
        .addItemInput(<mets:living_circuit>*2)
	.addItemOutput(<environmentaltech:void_ore_miner_cont_6>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline16", "assemblyline",25)
	.addEnergyPerTickInput(5196000)
        .addItemInput(<mekanism:teleportationcore>*64)
        .addItemInput(<contenttweaker:crystal_circuit>*32)
        .addItemInput(<extraplanets:gravity_controller>*10)
        .addItemInput(<contenttweaker:kevlar_plate>*8)
        .addItemInput(<contenttweaker:latex_plate>*12)
        .addItemInput(<mets:superconducting_cable>*2)
        .addItemInput(<stlpigmod:advanced_circuit_group>*16)
        .addItemInput(<contenttweaker:material_part:17>*64)
	.addItemOutput(<contenttweaker:singularity_gravity_controller>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline17", "assemblyline",125)
	.addEnergyPerTickInput(20480000)
        .addItemInput(<contenttweaker:core4>*1)
        .addItemInput(<contenttweaker:resource5>*36)
        .addItemInput(<contenttweaker:plant5>*36)
	.addItemOutput(<contenttweaker:core5>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline18", "assemblyline",125)
	.addEnergyPerTickInput(51960000)
        .addItemInput(<contenttweaker:core5>*1)
        .addItemInput(<contenttweaker:resource6>*36)
        .addItemInput(<contenttweaker:plant6>*36)
	.addItemOutput(<contenttweaker:core6>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline19", "assemblyline",50)
	.addEnergyPerTickInput(51960000)
        .addItemInput(<mets:living_circuit>*6)
        .addItemInput(<mets:neutron_plate>*64)
        .addItemInput(<mets:super_iridium_compress_plate>*64)
        .addItemInput(<mets:field_generator>*24)
        .addItemInput(<ic2:te:80>*20)
	.addItemOutput(<mets:te:25>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline20", "assemblyline",50)
	.addEnergyPerTickInput(51960000)
        .addItemInput(<mets:living_circuit>*6)
        .addItemInput(<mets:neutron_plate>*64)
        .addItemInput(<contenttweaker:latex_plate>*64)
        .addItemInput(<mets:field_generator>*24)
        .addItemInput(<ic2:te:80>*20)
	.addItemOutput(<mets:te:26>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline21", "assemblyline",20)
	.addEnergyPerTickInput(750000)
        .addItemInput(<fluxnetworks:fluxcore>*64)
	.addItemInput(<contenttweaker:ender_ingot>*56)
        .addItemInput(<stellarlightresurrection:bedrockium_ingot>*32)
        .addItemInput(<contenttweaker:uu_metal>*4)
        .addItemInput(<deepmoblearning:machine_casing>*16)
        .addItemInput(<nuclearcraft:part:3>*48)
        .addItemInput(<avaritia:block_resource>*1)
        .addItemInput(<contenttweaker:storage_component_physical_1024k>*1)
	.addItemOutput(<contenttweaker:clone_black_box>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline22", "assemblyline",20)
	.addEnergyPerTickInput(512000)
        .addItemInput(<contenttweaker:parallel_neutron_collector_block>*4)
	.addItemInput(<stellarlight:battery>.withTag({charge: 1.28E10})*1)
        .addItemInput(<stellarlightresurrection:bedrockium_ingot>*8)
        .addItemInput(<contenttweaker:amethyst_wafer>*12)
	.addItemOutput(<contenttweaker:parallel_neutron_collector_core>*2)
	.build();

//
RecipeBuilder.newBuilder("assemblyline23", "assemblyline",80)
	.addEnergyPerTickInput(2560000)
	.addItemInput(<speedyhoppers:speedyhopper_mk3>*64)
	.addItemInput(<contenttweaker:stellarium_wafer>*64)
        .addItemInput(<contenttweaker:polybenzimidazole_ingot>*48)
        .addItemInput(<stellarlightresurrection:bedrockium_ingot>*16)
        .addItemInput(<contenttweaker:teflon_plate>*12)
        .addItemInput(<mets:field_generator>*2)
        .addItemInput(<contenttweaker:storage_component_fluid_4096k>*4)
        .addItemInput(<contenttweaker:storage_component_gas_4096k>*4)
	.addItemOutput(<contenttweaker:darkhole_cyclone_machine>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline24", "assemblyline",400)
	.addEnergyPerTickInput(360000)
	.addItemInput(<appliedenergistics2:material:22>*64)
	.addItemInput(<ic2:cable:2>.withTag({type: 2 as byte, insulation: 0 as byte})*64)
	.addItemInput(<appliedenergistics2:material:30>*60)
	.addItemInput(<appliedenergistics2:material:27>*60)
	.addItemInput(<threng:big_assembler:3>*32)
	.addItemInput(<advanced_solar_panels:crafting:2>*32)
	.addItemInput(<contenttweaker:crystal_blue_carbon_nano_lanthanum_alloy>*8)
	.addItemInput(<contenttweaker:pcb_plus_board>*1)
	.addItemOutput(<contenttweaker:plusin_speed>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline25", "assemblyline",400)
	.addEnergyPerTickInput(360000)
	.addItemInput(<refinedstorage:fluid_storage_part:3>*28)
	.addItemInput(<contenttweaker:pcb_plus_board>*4)
	.addItemInput(<stlpigmod:aluminum_honeycomb_ingot>*8)
	.addItemInput(<threng:material:14>*64)
	.addItemInput(<threng:machine:4>*48)
	.addItemInput(<contenttweaker:mix_stellarium_dust>*60)
	.addItemInput(<appliedenergistics2:material:43>*64)
	.addItemInput(<appliedenergistics2:material:44>*64)
        .addItemOutput(<contenttweaker:floppy_disk>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline26", "assemblyline",10)
	.addEnergyPerTickInput(2000000)
	.addItemInput(<contenttweaker:rainbow_metal>*4)
	.addItemInput(<contenttweaker:crystal_circuit>*48)
	.addItemInput(<appliedenergistics2:material:16>*64)
	.addItemInput(<appliedenergistics2:material:20>*64)
	.addItemInput(<appliedenergistics2:material:18>*64)
	.addItemInput(<appliedenergistics2:material:17>*64)
        .addItemOutput(<contenttweaker:colorful_processor>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline27", "assemblyline",20)
	.addEnergyPerTickInput(600000)
	.addItemInput(<mets:te:37>*1)
	.addItemInput(<stlpigmod:advanced_circuit_group>*1)
	.addItemInput(<advanced_solar_panels:crafting:9>*4)
	.addItemInput(<draconicevolution:particle_generator:2>*8)
        .addItemOutput(<contenttweaker:particle_fusion_core>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline28", "assemblyline",20)
	.addEnergyPerTickInput(6000000)
	.addItemInput(<contenttweaker:bedrock_magnetic_shaft_ingot>*2)
	.addItemInput(<stlpigmod:super_machine_frame>*8)
	.addItemInput(<contenttweaker:crystal_circuit>*12)
	.addItemInput(<immersiveengineering:wirecoil:2>*6)
        .addItemOutput(<contenttweaker:magnetic_motor>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline29", "assemblyline",5)
	.addEnergyPerTickInput(6000000)
	.addItemInput(<contenttweaker:carbon_nanotube>*8)
	.addItemInput(<contenttweaker:beryl_wafer>*6)
	.addItemInput(<threng:material:14>*6)
	.addItemInput(<threng:material:6>*6)
	.addItemInput(<contenttweaker:kevlar_plate>*2)
	.addItemInput(<contenttweaker:pcb_plus_board>*1)
	.addItemInput(<extraplanets:massive_battery>.withTag({electricity: 500000.0 as float})*1)
        .addItemOutput(<contenttweaker:basic_chip>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline30", "assemblyline",20)
	.addEnergyPerTickInput(6000000)
	.addItemInput(<contenttweaker:basic_chip>*4)
	.addItemInput(<avaritia:resource:3>*6)
        .addItemOutput(<contenttweaker:basic_chip_set>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline31", "assemblyline",40)
	.addEnergyPerTickInput(6000000)
	.addItemInput(<contenttweaker:basic_chip_set>*1)
	.addItemInput(<extraplanets:iodide_salt>*64)
	.addItemInput(<extraplanets:iodide_salt>*64)
	.addItemInput(<extraplanets:iodide_salt>*64)
        .addItemOutput(<contenttweaker:iodinated_chip_set>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline32", "assemblyline",10)
	.addEnergyPerTickInput(6000000)
	.addItemInput(<deepmoblearning:trial_keystone>*1)
	.addItemInput(<contenttweaker:samarium_ingot>*64)
	.addItemInput(<contenttweaker:pcb_plus_board>*2)
	.addItemInput(<contenttweaker:storage_component_fluid_4096k>*24)
        .addItemOutput(<contenttweaker:magnetized_samarium_test_base_module>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline33", "assemblyline",10)
	.addEnergyPerTickInput(60000000)
	.addItemInput(<stlpigmod:tunneling_cable>*1)
	.addItemInput(<contenttweaker:super_tritanium_ingot>*48)
	.addItemInput(<contenttweaker:naquadah_chunk>*4)
	.addItemInput(<contenttweaker:naquadah_ingot>*2)
	.addItemInput(<contenttweaker:abyssal_ingot>*16)
	.addItemInput(<contenttweaker:scandium_block>*2)
        .addItemOutput(<stlpigmod:unlimited_tunneling_cable>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline34", "assemblyline",10)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<contenttweaker:cerium_ingot>*64)
	.addItemInput(<contenttweaker:cerium_ingot>*64)
	.addItemInput(<contenttweaker:metastable_oganesson_ingot>*4)
	.addItemInput(<contenttweaker:crystal_circuit>*12)
	.addItemInput(<stlpigmod:palladium_alloy_glass>*8)
	.addItemInput(<matteroverdrive:isolinear_circuit:3>*2)
	.addItemInput(<contenttweaker:super_stone>*2)
        .addItemOutput(<contenttweaker:special_constrainer>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline35", "assemblyline",50)
	.addEnergyPerTickInput(75000000)
	.addItemInput(<stlpigmod:zero_dust_ore>*4)
	.addItemInput(<contenttweaker:mix_plastic_plate>*4)
	.addItemInput(<mets:super_iridium_compress_plate>*10)
	.addItemInput(<contenttweaker:prismarine_steel>*2)
	.addItemInput(<contenttweaker:floppy_disk>*2)
        .addItemOutput(<contenttweaker:space_block>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline36", "assemblyline",10)
	.addEnergyPerTickInput(2560000)
	.addItemInput(<extraplanets:tier5_items:5>*8)
	.addItemInput(<stlpigmod:ruthenium_ingot>*8)
	.addItemInput(<contenttweaker:graphene>*6)
	.addItemInput(<extraplanets:wafer:3>*4)
	.addItemInput(<matteroverdrive:isolinear_circuit:1>*4)
	.addItemInput(<mets:diamond_lens>*2)
        .addItemOutput(<contenttweaker:doped_ruby_processing_module>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline37", "assemblyline",10)
	.addEnergyPerTickInput(2560000)
	.addItemInput(<mets:advanced_lithium_battery>*1)
	.addItemInput(<matteroverdrive:isolinear_circuit:2>*8)
	.addItemInput(<contenttweaker:crystal_circuit>*16)
	.addItemInput(<contenttweaker:graphene>*64)
        .addItemOutput(<contenttweaker:graphene_battery>*1)
	.build();
	
//
RecipeBuilder.newBuilder("assemblyline38", "assemblyline",10)
	.addEnergyPerTickInput(2560000)
	.addItemInput(<contenttweaker:graphene_battery>*2)
	.addItemInput(<stlpigmod:rit_alloy>*4)
	.addItemInput(<ae2enhanced:singularity_chamber>*4)
	.addItemInput(<avaritia:singularity:7>*1)
        .addItemOutput(<contenttweaker:lead_condensed_star_capacitor>*1)
	.build();
	
//
RecipeBuilder.newBuilder("assemblyline39", "assemblyline",20)
	.addEnergyPerTickInput(2560000)
	.addItemInput(<modularmachinery:blockupgradebus>*1)
	.addItemInput(<contenttweaker:pcb_board>*4)
	.addItemInput(<contenttweaker:doped_ruby_processing_module>*1)
	.addItemInput(<contenttweaker:graphene_battery>*4)
        .addItemOutput(<modularmachinery:blockupgradebus:1>*1)
	.build();
	
//
RecipeBuilder.newBuilder("assemblyline40", "assemblyline",20)
	.addEnergyPerTickInput(2560000)
	.addItemInput(<modularmachinery:blockupgradebus:1>*1)
	.addItemInput(<contenttweaker:pcb_plus_board>*4)
	.addItemInput(<contenttweaker:doped_ruby_processing_module>*4)
	.addItemInput(<contenttweaker:graphene_battery>*16)
        .addItemOutput(<modularmachinery:blockupgradebus:2>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline41", "assemblyline",20)
	.addEnergyPerTickInput(480000)
	.addItemInput(<contenttweaker:titanium_platinum_vanadium_alloy_ingot>*8)
	.addItemInput(<mets:superconducting_cable>*8)
	.addItemInput(<refinedstorage:storage_part:3>*2)
	.addItemInput(<stlpigmod:advanced_circuit_group>*1)
	        .addItemOutput(<mets:field_generator>*1)
	.build();
	
//
RecipeBuilder.newBuilder("assemblyline42", "assemblyline",40)
	.addEnergyPerTickInput(300000000)
	.addItemInput(<mets:te:32>*1)
	.addItemInput(<contenttweaker:cerium_ingot>*64)
	.addItemInput(<avaritia:resource:3>*20)
	.addItemInput(<contenttweaker:high_speed_steel_block>*4)
	.addItemInput(<matteroverdrive:isolinear_circuit:1>*2)
	        .addItemOutput(<contenttweaker:precision_timing_arm>*1)
	.build();
	
//
RecipeBuilder.newBuilder("assemblyline43", "assemblyline",20)
	.addEnergyPerTickInput(2560000)
	.addItemInput(<contenttweaker:dark_singularity>*1)
	.addItemInput(<stlpigmod:br_alloy>*8)
	.addItemInput(<contenttweaker:galvanized_square_steel>*20)
	.addItemInput(<enderio:item_alloy_ingot:2>*60)
	.addItemInput(<mekanism:speedupgrade>*4)
	        .addItemOutput(<contenttweaker:constrained_black_crystal_device>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline44", "assemblyline",20)
	.addEnergyPerTickInput(102400000)
	.addItemInput(<stellarlight:martix_singularity>*1)
	.addItemInput(<contenttweaker:stardata>*1)
	.addItemInput(<contenttweaker:colorful_processor>*2)
	.addItemInput(<mekanism:energyupgrade>*8)
	        .addItemOutput(<contenttweaker:biominer_core>*1)
	.build();

//
RecipeBuilder.newBuilder("assemblyline45", "assemblyline",10)
	.addEnergyPerTickInput(2048000000)
	.addItemInput(<stlpigmod:br_alloy>*24)
	.addItemInput(<contenttweaker:hyper_transit_metal_ingot>*4)
	.addItemInput(<mekanismgenerators:reactorglass:1>*64)
	.addItemInput(<stlpigmod:ether_machine_frame>*1)
	.addItemInput(<contenttweaker:doped_ruby_processing_module>*1)
	        .addItemOutput(<stlpigmod:antimatter_shield_matrix>*20)
	.build();
	
//
RecipeBuilder.newBuilder("assemblyline46", "assemblyline",60)
	.addEnergyPerTickInput(48000000)
	.addItemInput(<stlpigmod:singularity_circuit_group>*2)
	.addItemInput(<contenttweaker:corrosion_resistant_substrate>*12)
	.addItemInput(<galacticraftcore:machine2:4>*20)
	.addItemInput(<galacticraftcore:machine4>*20)
	.addItemInput(<stellarlightresurrection:stellar_zinc_frame>*8)	
	.addItemInput(<stlpigmod:corrosion_resistance_machine_frame>*28)
	.addItemInput(<contenttweaker:better_hv_cable>*60)
	        .addItemOutput(<stellarlightresurrection:large_aerospace_factory>*1)
	.build();