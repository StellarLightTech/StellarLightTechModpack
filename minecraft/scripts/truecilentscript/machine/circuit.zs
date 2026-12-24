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
RecipeBuilder.newBuilder("circuit1", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:ic2distilled_water>*2000)
	.addItemInput(<contenttweaker:circuit_board_substrate>*1)
	.addItemInput(<deepmoblearning:soot_covered_redstone>*20)
	.addItemInput(<mekanism:enrichedalloy>*16)
	.addItemInput(<aoa3:limonite_lamp_off>*4)
	.addItemInput(<contenttweaker:better_copper_cable>*12)
	.addItemInput(<refinedstorage:quartz_enriched_iron>*24)
	.addItemInput(<galacticraftcore:basic_item:13>*1)
	.addItemInput(<mekanism:controlcircuit>*8)
	.addItemInput(<minecraft:flint>*64)
	.addItemOutput(<ic2:crafting:1>*1)
	.build();

//
RecipeBuilder.newBuilder("circuit2", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:acid_mixedliquids>*2000)
	.addItemInput(<ic2:crafting:1>*1)
	.addItemInput(<contenttweaker:beryl_wafer>*28)
	.addItemInput(<mekanism:teleportationcore>*16)
	.addItemInput(<contenttweaker:better_hv_cable>*12)
	.addItemInput(<contenttweaker:latex_plate>*10)
	.addItemInput(<appliedenergistics2:material:38>*4)
	.addItemInput(<contenttweaker:jade_chip>*18)
	.addItemInput(<immersiveengineering:material:27>*8)
	.addItemInput(<mekanism:controlcircuit:2>*16)
	.addItemOutput(<ic2:crafting:2>*1)
	.build();


//
RecipeBuilder.newBuilder("circuit3", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:fluorine_oxidation_netherite_liquids>*2000)
	.addItemInput(<ic2:crafting:2>*1)
	.addItemInput(<contenttweaker:bedrock_chip>*28)
	.addItemInput(<contenttweaker:crystal_circuit>*64)
	.addItemInput(<mets:superconducting_cable>*12)
	.addItemInput(<contenttweaker:crystal_matrix_transmitter>*24)
	.addItemInput(<mets:super_iridium_compress_plate>*16)
	.addItemInput(<contenttweaker:pcb_board>*20)
	.addItemInput(<draconicevolution:energy_pylon>*8)
	.addItemInput(<contenttweaker:teflon_plate>*20)
	.addItemOutput(<mets:super_circuit>*1)
	.build();


//
RecipeBuilder.newBuilder("circuit4", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:enzyme_uu>*2000)
	.addItemInput(<mets:super_circuit>*1)
	.addItemInput(<stlpigmod:carbon_heating_module>*40)
	.addItemInput(<contenttweaker:electricnano_operater>*12)
	.addItemInput(<contenttweaker:corrosion_resistant_substrate>*28)
	.addItemInput(<contenttweaker:bio_fiber_roll>*24)
	.addItemInput(<contenttweaker:clone_black_box>*16)
	.addItemInput(<contenttweaker:bio_plastic_plate>*48)
	.addItemInput(<mets:field_generator>*12)
	.addItemInput(<mets:neutron_plate>*56)
	.addItemOutput(<mets:living_circuit>*1)
	.build();

//
RecipeBuilder.newBuilder("circuit5", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:concentrated_anmony>*2000)
	.addItemInput(<mets:living_circuit>*1)
	.addItemInput(<contenttweaker:small_singularity>*4)
	.addItemInput(<contenttweaker:constrained_black_crystal_device>*2)
	.addItemInput(<contenttweaker:singularity_gravity_controller>*6)
	.addItemInput(<contenttweaker:colorful_processor>*12)
	.addItemInput(<contenttweaker:mix_plastic_plate>*48)
	.addItemInput(<contenttweaker:doped_ruby_processing_circuit>*32)
	.addItemInput(<contenttweaker:lead_condensed_star_capacitor>*1)
	.addItemInput(<contenttweaker:darkhole_cyclone_machine>*8)
	.addItemOutput(<stlpigmod:singularity_circuit>*1)
	.build();

//
RecipeBuilder.newBuilder("circuit6", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:nano_gold>*2000)
	.addItemInput(<stlpigmod:singularity_circuit>*1)
	.addItemInput(<contenttweaker:plusin_speed>*64)
	.addItemInput(<extraplanets:tier7_items>*8)
	.addItemInput(<contenttweaker:iodinated_chip_set>*10)
	.addItemInput(<contenttweaker:forever_clock>*14)
	.addItemInput(<contenttweaker:floppy_disk>*24)
	.addItemInput(<contenttweaker:magnetized_samarium_test_base_module>*16)
	.addItemInput(<contenttweaker:precision_timing_arm>*4)
	.addItemInput(<contenttweaker:corrosion_resistant_crystal>*12)
	.addItemOutput(<stlpigmod:timing_circuit>*1)
	.build();

//
RecipeBuilder.newBuilder("circuit7", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:einstein_liquids>*2000)
	.addItemInput(<stlpigmod:timing_circuit>*1)
	.addItemInput(<stlpigmod:decay_star>*32)
	.addItemInput(<stlpigmod:unlimited_tunneling_cable>*60)
	.addItemInput(<contenttweaker:rainbow_metal_anchor>*24)
	.addItemInput(<stlpigmod:condensed_singularity>*8)
	.addItemInput(<contenttweaker:super_energy_exciter>*16)
	.addItemInput(<stellarlight:atom>*52)
	.addItemInput(<contenttweaker:metastable_suppressor>*10)
	.addItemInput(<contenttweaker:special_constrainer>*28)
	.addItemOutput(<stlpigmod:decay_circuit>*1)
	.build();

//
RecipeBuilder.newBuilder("circuit8", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:nv_all_protein>*2000)
	.addItemInput(<stlpigmod:decay_circuit>*1)
	.addItemInput(<contenttweaker:space_time_twisted_core>*10)
	.addItemInput(<contenttweaker:tentacle_copper_computing_crystal>*6)
	.addItemInput(<contenttweaker:heaven_star_capacitor>*14)
	.addItemInput(<contenttweaker:wetware_substrate>*20)
	.addItemInput(<contenttweaker:absolute_zero_cooler>*60)
	.addItemInput(<contenttweaker:hyper_pressure_blazing_rock_heat_pump>*28)
	.addItemInput(<contenttweaker:sweetener_crystal_coil>*12)
	.addItemInput(<contenttweaker:final_engine>*4)
	.addItemOutput(<stlpigmod:bio_circuit>*1)
	.build();

//
RecipeBuilder.newBuilder("circuit9", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:origin_liquids>*2000)
	.addItemInput(<stlpigmod:bio_circuit>*1)
	.addItemInput(<contenttweaker:micro_star_shaping_device>*12)
	.addItemInput(<contenttweaker:dystopia_chip>*40)
	.addItemInput(<contenttweaker:strong_gluon_binder_box>*10)
	.addItemInput(<stlpigmod:relativistic_heat_capacitor>*28)
	.addItemInput(<contenttweaker:stellar_piston>*24)
	.addItemInput(<contenttweaker:mix_cable_coil>*64)
	.addItemInput(<contenttweaker:quark_resonator>*16)
	.addItemInput(<contenttweaker:doublelunar_metal_stabilizer_core>*4)
	.addItemOutput(<stlpigmod:original_circuit>*1)
	.build();

//
RecipeBuilder.newBuilder("circuit10", "circuit_workshop",5)
	.addEnergyPerTickInput(100)
	.addFluidInput(<liquid:cosmic_crystal>*2000)
	.addItemInput(<stlpigmod:original_circuit>*1)
	.addItemInput(<contenttweaker:spatial_crystal>*36)
	.addItemInput(<stlpigmod:semicured_escape_tesseract>*16)
	.addItemInput(<stlpigmod:supergravity_crystal>*20)
	.addItemInput(<stlpigmod:water_drop>*2)
	.addItemInput(<stlpigmod:monolithic_eye_of_universe>*4)
	.addItemInput(<stlpigmod:conway_life_time_carrier>*8)
	.addItemInput(<ae2enhanced:conformal_invariant_charge>*52)
	.addItemInput(<stlpigmod:end_constrained_nebulium_controller>*10)
	.addItemOutput(<stlpigmod:vitreous_circuit>*1)
	.build();
