#priority 550
#loader crafttweaker reloadable

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("liquidmachinemaker_aurora_core", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<minecraft:clock>*1)
        .addItemInput(<ic2:crafting:2>*36)
        .addItemInput(<avaritia:block_resource:2>*64)
        .addItemInput(<appliedenergistics2:dense_energy_cell>*32)
        .addItemInput(<enderio:item_material:55>*16)
        .addItemInput(<contenttweaker:auroral_crystal_block>*9)
        .addItemInput(<contenttweaker:unstable_aurora_crystal>*16)
        .addItemInput(<theaurorian:auroriansteelblock>*64)
	.addFluidInput(<liquid:netherite_liquids>*2000)
	.addItemOutput(<contenttweaker:aurora_core>*1)
	.build();

RecipeBuilder.newBuilder("liquidmachinemaker_four_ele_miner_large", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<contenttweaker:four_ele_gem>*32)
        .addItemInput(<contenttweaker:controller_four_ele_miner>*1)
        .addItemInput(<environmentaltech:void_ore_miner_cont_5>*1)
	.addFluidInput(<liquid:netherite_liquids>*2000)
	.addItemOutput(<contenttweaker:controller_four_ele_miner_big>*1)
	.build();

//
RecipeBuilder.newBuilder("liquidmachinemaker300", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<galacticraftcore:basic_item:12>*1)
        .addItemInput(<galacticraftplanets:basic_item_venus:6>*1)
        .addItemInput(<aoa3:jade_lamp_off>*4)
        .addItemInput(<matteroverdrive:tritanium_plate>*20)
	.addItemOutput(<contenttweaker:jade_chip>*1)
	.build();

//
RecipeBuilder.newBuilder("liquidmachinemaker400", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<galacticraftcore:basic_item:12>*4)
        .addItemInput(<galacticraftplanets:basic_item_venus:6>*4)
        .addItemInput(<stellarlightresurrection:bedrockium_ingot>*2)
        .addItemInput(<enderio:block_infinity>*6)
        .addItemInput(<matteroverdrive:tritanium_block>*8)
        .addItemInput(<contenttweaker:stellarium_wafer>*4)
	.addItemOutput(<contenttweaker:bedrock_chip>*1)
	.build();

//
RecipeBuilder.newBuilder("liquidmachinemaker100", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<deepmoblearning:machine_casing>*64)
        .addItemInput(<industrialforegoing:mob_duplicator>*20)
        .addItemInput(<mets:super_circuit>*1)
        .addItemInput(<minecraft:blaze_powder>*8)
        .addItemInput(<moreplates:vivid_alloy_gear>*12)
        .addItemInput(<avaritia:resource:1>*4)
        .addItemInput(<enderio:item_material:15>*32)
	.addFluidInput(<liquid:abyssal_liquids>*4000)
	.addItemOutput(<deepmoblearning:trial_keystone>*1)
        .build();

//
RecipeBuilder.newBuilder("liquidmachinemakerlfw", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<contenttweaker:aluminum_3003_anti_rust>*6)
        .addItemInput(<contenttweaker:aviation_structural_adhesive>*4)
	.addFluidInput(<liquid:end_liquids>*1000)
	.addItemOutput(<stlpigmod:aluminum_honeycomb>*1)
        .build();
		
//
RecipeBuilder.newBuilder("liquidmachinemakerxdl1", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<stlpigmod:unlimited_tunneling_cable>*1)
        .addItemInput(<stlpigmod:superconductor_base_c9>*16)
	.addFluidInput(<liquid:phonon_medium>*100)
	.addItemOutput(<stlpigmod:relativistic_cable>*1)
        .build();
		
//
RecipeBuilder.newBuilder("liquidmachinemakerxdl2", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<stlpigmod:relativistic_cable>*2)
        .addItemInput(<immersiveengineering:wirecoil:7>*64)
        .addItemInput(<contenttweaker:time_plate>*8)	
        .addItemInput(<stlpigmod:tentacle_copper>*10)	
        .addItemInput(<contenttweaker:pa_liquids_constraint_unit>*1)			
	.addFluidInput(<liquid:phonon_medium>*500)
	.addItemOutput(<stlpigmod:relativistic_heat_capacitor>*1)
        .build();
		
//
RecipeBuilder.newBuilder("liquidmachinemakerxdl3", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_heat_pump>*1)
        .addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_coil>*4)
        .addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_screw>*8)	
		.addItemInput(<stlpigmod:transcendent_metal_stick>*4)	
        .addItemInput(<contenttweaker:tier_six_singularity>*1)			
        .addItemInput(<avaritia:singularity:2>*4)			
        .addItemInput(<avaritia:singularity:10>*4)		
        .addItemInput(<avaritia:singularity:11>*4)		
	.addFluidInput(<liquid:transcendent_metal_liquids>*8000)
	.addItemOutput(<contenttweaker:stellar_piston>*1)
        .build();
		
//
RecipeBuilder.newBuilder("liquidmachinemakerfinal1", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<stlpigmod:time_frame>*12)		
        .addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_ingot>*48)			
        .addItemInput(<contenttweaker:micro_star_shaping_device>*1)		
	.addFluidInput(<liquid:transcendent_metal_liquids>*20000)
	.addItemOutput(<stlpigmod:sun_casing>*12)
        .build();
		
//
RecipeBuilder.newBuilder("liquidmachinemakerfinal2", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<stlpigmod:sun_casing>*1)		
        .addItemInput(<contenttweaker:origin_ingot>*1)			
        .addItemInput(<avaritiaddons:infinity_glass>*4)		
	.addFluidInput(<liquid:phonon_medium>*500)
	.addItemOutput(<stlpigmod:white_casing>*12)
        .build();
		
//
RecipeBuilder.newBuilder("liquidmachinemakerfinal3", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<stlpigmod:sun_casing>*1)		
        .addItemInput(<stlpigmod:displaced_particle_ingot>*1)			
        .addItemInput(<avaritiaddons:infinity_glass>*4)		
	.addFluidInput(<liquid:phonon_medium>*500)
	.addItemOutput(<stlpigmod:black_casing>*12)
        .build();
		
//
RecipeBuilder.newBuilder("liquidmachinemakerfinal4", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<stlpigmod:origin_circuit_group>*2)		
        .addItemInput(<stlpigmod:nebula_casing>*24)		
        .addItemInput(<avaritiaddons:infinity_glass>*48)		
        .addItemInput(<contenttweaker:doublelunar_metal_stabilizer_core>*4)			
        .addItemInput(<contenttweaker:eternity_cable_coil>*64)		
        .addItemInput(<ae2enhanced:differential_form_stabilizer>*20)		
	.addFluidInput(<liquid:phonon_medium>*10000)
	.addItemOutput(<stellarlightresurrection:cosmic_fusion>*1)
        .build();

//
RecipeBuilder.newBuilder("liquidmachinemakerfinal5", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<contenttweaker:space_time_twisted_core>*4)		
        .addItemInput(<stlpigmod:doublelunar_metal_ingot>*12)		
        .addItemInput(<stlpigmod:superconductor_base_cx>*60)			
        .addItemInput(<stlpigmod:relativistic_cable>*24)		
        .addItemInput(<stlpigmod:collapse_proof_glass>*20)		
	.addFluidInput(<liquid:mini_cosmos_crystal>*2500)
	.addItemOutput(<stlpigmod:monolithic_eye_of_universe>*1)
        .build();
		
		
//
RecipeBuilder.newBuilder("liquidmachinemakerae2e1", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<ecoaeextension:extendable_fabricator_subsystem_l9>*2)		
        .addItemInput(<ecoaeextension:efabricator_parallel_proc_l9>*18)			
        .addItemInput(<ae2enhanced:assembly_stabilizer>*16)		
        .addItemInput(<ae2enhanced:assembly_casing>*36)		
	.addFluidInput(<liquid:abyssal_liquids>*25000)
	.addItemOutput(<ae2enhanced:assembly_controller>*1)
        .build();
		
//
RecipeBuilder.newBuilder("liquidmachinemakerstl1", "liquidmachinemaker",2)
	.addEnergyPerTickInput(10000)
        .addItemInput(<ic2:resource:13>*12)
        .addItemInput(<stlpigmod:advanced_circuit_group>*2)
        .addItemInput(<avaritia:block_resource:2>*4)
        .addItemInput(<immersiveengineering:wooden_device0:2>*8)
        .addItemInput(<ore:wireSteel>*16)
        .addItemInput(<ore:blockSteel>*8)
        .addItemInput(<enderio:item_capacitor_melodic>*2)
	.addFluidInput(<liquid:netherite_liquids>*4000)
	.addItemOutput(<stellarlightresurrection:large_engineer_station>*1)
	.build();