#priority 5500
#loader crafttweaker reloadable

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("machinecasingproducer1", "machinecasingproducer",5)
        .addItemInput(<minecraft:iron_block>*1)
	.addItemOutput(<ic2:resource:12>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*120)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer2", "machinecasingproducer",5)
        .addItemInput(<deepmoblearning:soot_covered_plate>*8)
	.addItemOutput(<deepmoblearning:machine_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*120)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer3", "machinecasingproducer",5)
        .addItemInput(<ic2:resource:12>*1)
        .addItemInput(<ic2:crafting:15>*8)
        .addItemInput(<ic2:crafting:3>*4)
        .addItemInput(<enderio:item_alloy_endergy_ingot:1>*12)
	.addItemOutput(<ic2:resource:13>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*120)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer4", "machinecasingproducer",5)
        .addItemInput(<enderio:block_alloy:8>*1)
        .addItemInput(<enderio:block_infinity>*1)
        .addItemInput(<enderio:item_material>*1)
	.addItemOutput(<enderio:item_material:66>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*230)
	.build();


//
RecipeBuilder.newBuilder("machinecasingproducer5", "machinecasingproducer",5)
        .addItemInput(<enderio:block_infinity>*1)
	.addItemOutput(<enderio:item_material>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*220)
	.build();





//
RecipeBuilder.newBuilder("machinecasingproducer6", "machinecasingproducer",5)
        .addItemInput(<ore:ingotSteel>*8)
	.addItemOutput(<mekanism:basicblock:8>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*120)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer7", "machinecasingproducer",5)
        .addItemInput(<mekanism:atomicalloy>*12)
        .addItemInput(<mekanism:basicblock:8>*4)
        .addItemInput(<ic2:crafting:3>*8)
	.addItemOutput(<mekanismgenerators:reactor:1>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer8", "machinecasingproducer",5)
        .addItemInput(<extraplanets:tier7_items:3>*24)
        .addItemInput(<stlpigmod:corrosion_resistance_machine_frame>*2)
        .addItemInput(<avaritia:resource:4>*8)
        .addItemInput(<contenttweaker:latex_plate>*16)
	.addItemOutput(<contenttweaker:dysen_block_mk1>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*1000)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer9", "machinecasingproducer",5)
        .addItemInput(<immersiveengineering:metal_device1:2>*2)
        .addItemInput(<ic2:crafting:1>*4)
        .addItemInput(<galacticraftcore:basic_item:9>*6)
	.addItemOutput(<immersiveengineering:metal_decoration0:6>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*100)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer10", "machinecasingproducer",5)
        .addItemInput(<ic2:resource:12>*2)
        .addItemInput(<ic2:resource:13>*1)
	.addItemOutput(<nuclearcraft:turbine_wall>*15)
        .addFluidOutput(<liquid:high_pressure_steam>
*150)
	.build();
//
RecipeBuilder.newBuilder("machinecasingproducer11", "machinecasingproducer",5)
        .addItemInput(<industrialforegoing:plastic>*32)
        .addItemInput(<cyclicmagic:apple_emerald>*32)
        .addItemInput(<enderio:item_material>*2)
	.addItemOutput(<industrialforegoing:villager_trade_exchanger>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer12", "machinecasingproducer",5)
        .addItemInput(<environmentaltech:structure_frame_4>*1)
        .addItemInput(<enderio:item_material:56>*1)
        .addItemInput(<environmentaltech:ionite_crystal>*12)
        .addItemInput(<avaritia:resource:1>*4)
	.addItemOutput(<environmentaltech:structure_frame_5>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*1500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer13", "machinecasingproducer",5)
        .addItemInput(<environmentaltech:structure_frame_5>*1)
        .addItemInput(<enderio:item_material:56>*2)
        .addItemInput(<environmentaltech:aethium_crystal>*20)
        .addItemInput(<galacticraftplanets:mars:8>*6)
	.addItemOutput(<environmentaltech:structure_frame_6>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*1500)
	.build();
        
//
RecipeBuilder.newBuilder("machinecasingproducer14", "machinecasingproducer",5)
        .addItemInput(<extrautils2:ingredients>*64)
        .addItemInput(<ic2:resource:13>*1)
        .addItemInput(<ic2:crafting:1>*4)
	.addItemOutput(<extrautils2:resonator>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer15", "machinecasingproducer",5)
        .addItemInput(<ic2:resource:13>*1)
        .addItemInput(<galacticraftcore:item_basic_moon:1>*12)
        .addItemInput(<mets:super_iridium_alloy>*1)
        .addItemInput(<contenttweaker:teflon_plate>*2)
        .addItemInput(<contenttweaker:galvanized_square_steel>*20)
	.addItemOutput(<stlpigmod:super_machine_frame>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer16", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:super_machine_frame>*1)
        .addItemInput(<stlpigmod:rit_alloy>*12)
        .addItemInput(<stlpigmod:high_purity_glassy_carbon_rod>*6)
        .addItemInput(<contenttweaker:graphene>*16)
        .addItemInput(<contenttweaker:kevlar_plate>*2)
        .addItemInput(<contenttweaker:high_speed_steel_block>*1)
	.addItemOutput(<stlpigmod:corrosion_resistance_machine_frame>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer17", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:super_machine_frame>*1)
        .addItemInput(<thermalfoundation:upgrade:35>*2)
        .addItemInput(<enderio:item_alloy_ingot:3>*32)
        .addItemInput(<mekanism:atomicalloy>*24)
        .addItemInput(<contenttweaker:titanium_platinum_vanadium_alloy_ingot>*8)
	.addItemOutput(<stlpigmod:rare_metals_forge_frame>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer18", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:corrosion_resistance_machine_frame>*1)
        .addItemInput(<stlpigmod:tombarthite_pane>*30)
        .addItemInput(<stlpigmod:br_alloy>*16)
        .addItemInput(<contenttweaker:bedrock_magnetic_shaft_ingot>*10)
        .addItemInput(<contenttweaker:crystal_blue_carbon_nano_lanthanum_alloy>*8)
	.addItemOutput(<stlpigmod:super_corrosion_resistance_machine_frame>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*675)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer19", "machinecasingproducer",5)
        .addItemInput(<deepmoblearning:machine_casing>*64)
        .addItemInput(<mekanism:basicblock2:7>*64)
        .addItemInput(<contenttweaker:tier_six_singularity>*1)
	.addItemOutput(<stlpigmod:ether_machine_frame>*8)
        .addFluidOutput(<liquid:high_pressure_steam>
*850)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer20", "machinecasingproducer",5)
        .addItemInput(<ic2:resource:12>*1)
        .addItemInput(<modularmachinery:blockcasing:4>*2)
        .addItemInput(<astralsorcery:itemcraftingcomponent:1>*8)
        .addItemInput(<astralsorcery:itemshiftingstar>*1)
	.addItemOutput(<contenttweaker:starlightmachineshell>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer21", "machinecasingproducer",5)
        .addItemInput(<avaritia:block_resource:2>*4)
	.addItemInput(<ic2:resource:13>*8)
        .addItemInput(<stellarlightresurrection:bedrockium_ingot>*4)
        .addItemInput(<aoa3:ivory_sapphire_lamp_off>*12)
	.addItemOutput(<contenttweaker:parallel_neutron_collector_block>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer22", "machinecasingproducer",5)
	.addItemInput(<ic2:resource:13>*1)
        .addItemInput(<avaritia:resource:4>*2)
        .addItemInput(<aoa3:ivory_amethyst_lamp_off>*4)
	.addItemOutput(<contenttweaker:neutron_compressor_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();
	
//
RecipeBuilder.newBuilder("machinecasingproducer23", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:super_corrosion_resistance_machine_frame>*1)
        .addItemInput(<contenttweaker:hyper_transit_metal_ingot>*6)
        .addItemInput(<contenttweaker:tennessine_ingot>*64)
        .addItemInput(<contenttweaker:enriched_silicate_naquadah_alloy>*18)
        .addItemInput(<contenttweaker:special_constrainer>*1)
	.addItemOutput(<stlpigmod:hyperspace_connector_housing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*750)
	.build();
	
//
RecipeBuilder.newBuilder("machinecasingproducer24", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:super_corrosion_resistance_machine_frame>*2)
        .addItemInput(<contenttweaker:tennessine_ingot>*24)
        .addItemInput(<contenttweaker:timekeeping_metal>*4)
        .addItemInput(<contenttweaker:circuit_block>*1)
	.addItemOutput(<stlpigmod:space_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*750)
	.build();
	
//
RecipeBuilder.newBuilder("machinecasingproducer25", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:hyperspace_connector_housing>*1)
        .addItemInput(<contenttweaker:time_plate>*8)
        .addItemInput(<contenttweaker:lichtenberg_ingot>*6)
        .addItemInput(<stlpigmod:rhugnor_ingot>*24)
        .addItemInput(<contenttweaker:magnetic_matter_housing>*8)
        .addItemInput(<stlpigmod:marrow_steel>*1)
	.addItemOutput(<stlpigmod:time_frame>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*1000)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer26", "machinecasingproducer",5)
	.addItemInput(<ic2:casing:3>*18)
	.addItemInput(<ic2:crafting>*4)
	.addItemOutput(<contenttweaker:circuit_board_substrate>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*100)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer27", "machinecasingproducer",5)
	.addItemInput(<mets:te:31>*4)
	.addItemInput(<mets:te:28>*1)
	.addItemInput(<mets:te:29>*1)
	.addItemInput(<mets:te:41>*1)
	.addItemInput(<mets:te:30>*30)
	.addItemOutput(<contenttweaker:super_oil_casing>*20)
        .addFluidOutput(<liquid:high_pressure_steam>
*4000)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer28", "machinecasingproducer",5)
	.addItemInput(<stlpigmod:super_corrosion_resistance_machine_frame>*8)
	.addItemInput(<contenttweaker:enriched_silicate_naquadah_alloy>*16)
	.addItemInput(<contenttweaker:bedrock_magnetic_shaft_ingot>*12)
	.addItemInput(<environmentaltech:structure_frame_6>*24)
	.addItemOutput(<stlpigmod:lagrange_shell>*64)
        .addFluidOutput(<liquid:high_pressure_steam>
*1000)
	.build();
	
//
RecipeBuilder.newBuilder("machinecasingproducer29", "machinecasingproducer",5)
        .addItemInput(<extraadventure:tier11_items_rocket:3>*24)
        .addItemInput(<stlpigmod:super_corrosion_resistance_machine_frame>*2)
        .addItemInput(<extraadventure:compressed_siriusb_glowstone_ingot>*8)
        .addItemInput(<contenttweaker:kevlar_plate>*16)
	.addItemOutput(<contenttweaker:dysen_block_mk2>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*2000)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer30", "machinecasingproducer",5)
        .addItemInput(<contenttweaker:eternity_housing>*24)
        .addItemInput(<stlpigmod:time_frame>*2)
        .addItemInput(<stlpigmod:doublelunar_metal_ingot>*8)
        .addItemInput(<contenttweaker:celestic_acid_oganesson_plate>*16)
	.addItemOutput(<contenttweaker:dysen_block_mk3>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*4000)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer31", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:time_frame>*2)
        .addItemInput(<contenttweaker:main_sequence_star_crystal_ingot>*24)
        .addItemInput(<stlpigmod:ethereal_lunar_ingot>*4)
        .addItemInput(<contenttweaker:circuit_block>*16)
	.addItemOutput(<stlpigmod:starfall_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*2500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer32", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:time_frame>*1)
        .addItemInput(<contenttweaker:main_sequence_star_crystal_ingot>*8)
        .addItemInput(<stlpigmod:ebbtide_ingot>*4)
        .addItemInput(<contenttweaker:end_constrained_nebulium_ingot>*8)
        .addItemInput(<contenttweaker:magnetohydrodynamically_constrained_starmatter_block>*2)
        .addItemInput(<contenttweaker:phononic_crystal>*1)
	.addItemOutput(<stlpigmod:nebula_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*1500)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer33", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:hyperspace_connector_housing>*1)
        .addItemInput(<contenttweaker:enriched_silicate_naquadah_alloy>*2)
        .addItemInput(<enderio:item_alloy_endergy_ingot:2>*48)
        .addItemInput(<contenttweaker:super_naquadah_chunk>*8)
	.addItemOutput(<stellarlightresurrection:naquadria_reinforced_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*750)
	.build();

//
RecipeBuilder.newBuilder("machinecasingproducer34", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:hyperspace_connector_housing>*1)
        .addItemInput(<stlpigmod:decay_crystal>*4)
        .addItemInput(<stlpigmod:aluminum_honeycomb_ingot>*2)
        .addItemInput(<contenttweaker:californium_ingot>*20)
        .addItemInput(<contenttweaker:super_stone>*60)
	.addItemOutput(<stlpigmod:mini_dimension_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*750)
	.build();
	
//
RecipeBuilder.newBuilder("machinecasingproducer35", "machinecasingproducer",5)
        .addItemInput(<stlpigmod:super_machine_frame>*1)
        .addItemInput(<contenttweaker:abyssal_ingot>*16)
        .addItemInput(<enderio:block_alloy:2>*8)
	.addItemOutput(<ae2enhanced:assembly_casing>*1)
        .addFluidOutput(<liquid:high_pressure_steam>
*500)
	.build();