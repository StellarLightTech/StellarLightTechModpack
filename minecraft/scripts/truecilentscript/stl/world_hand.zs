#priority 5501
#loader crafttweaker reloadable

// ===== Step 1: 注册辅助流体 =====
mods.stellarlightresurrection.recipe.CircuitAssembly.registerAuxFluid(<liquid:nv_liquids>, 5);

// ===== Step 2: 配方 =====
//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <contenttweaker:circuit_board_substrate> * 1,
    <liquid:ic2distilled_water> * 2000,
    1,
    [
        <deepmoblearning:soot_covered_redstone> * 20,
        <mekanism:enrichedalloy> * 16,
        <aoa3:limonite_lamp_off> * 4,
        <contenttweaker:better_copper_cable> * 12,
        <refinedstorage:quartz_enriched_iron> * 24,
        <galacticraftcore:basic_item:13> * 1,
        <mekanism:controlcircuit> * 8,
        <minecraft:flint> * 64,
    ],
    <liquid:circuit_1> * 5,
    300.0
);

//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <ic2:crafting:1> * 1,
    <liquid:acid_mixedliquids> * 2000,
    1,
    [
        <contenttweaker:beryl_wafer> * 28,
        <mekanism:teleportationcore> * 16,
        <contenttweaker:better_hv_cable> * 12,
        <contenttweaker:latex_plate> * 10,
        <appliedenergistics2:material:38> * 4,
        <contenttweaker:jade_chip> * 18,
        <immersiveengineering:material:27> * 8,
        <mekanism:controlcircuit:2> * 16,
    ],
    <liquid:circuit_2> * 5,
    300.0
);

//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <ic2:crafting:2> * 1,
    <liquid:fluorine_oxidation_netherite_liquids> * 2000,
    1,
    [
        <contenttweaker:bedrock_chip> * 28,
        <contenttweaker:crystal_circuit> * 64,
        <mets:superconducting_cable> * 12,
        <contenttweaker:crystal_matrix_transmitter> * 24,
        <mets:super_iridium_compress_plate> * 16,
        <contenttweaker:pcb_board> * 20,
        <draconicevolution:energy_pylon> * 8,
        <contenttweaker:teflon_plate> * 20,
    ],
    <liquid:circuit_3> * 5,
    300.0
);

//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <mets:super_circuit> * 1,
    <liquid:enzyme_uu> * 2000,
    1,
    [
        <stlpigmod:carbon_heating_module> * 40,
        <contenttweaker:electricnano_operater> * 12,
        <contenttweaker:corrosion_resistant_substrate> * 28,
        <contenttweaker:bio_fiber_roll> * 24,
        <contenttweaker:clone_black_box> * 16,
        <contenttweaker:bio_plastic_plate> * 48,
        <mets:field_generator> * 12,
        <mets:neutron_plate> * 56,
    ],
    <liquid:circuit_4> * 5,
    300.0
);

//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <mets:living_circuit> * 1,
    <liquid:concentrated_anmony> * 2000,
    1,
    [
        <contenttweaker:small_singularity> * 4,
        <contenttweaker:constrained_black_crystal_device> * 2,
        <contenttweaker:singularity_gravity_controller> * 6,
        <contenttweaker:colorful_processor> * 12,
        <contenttweaker:mix_plastic_plate> * 48,
        <contenttweaker:doped_ruby_processing_circuit> * 32,
        <contenttweaker:lead_condensed_star_capacitor> * 1,
        <contenttweaker:darkhole_cyclone_machine> * 8,
    ],
    <liquid:circuit_5> * 5,
    300.0
);

//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <stlpigmod:singularity_circuit> * 1,
    <liquid:nano_gold> * 2000,
    1,
    [
        <contenttweaker:plusin_speed> * 64,
        <extraplanets:tier7_items> * 8,
        <contenttweaker:iodinated_chip_set> * 10,
        <contenttweaker:forever_clock> * 14,
        <contenttweaker:floppy_disk> * 24,
        <contenttweaker:magnetized_samarium_test_base_module> * 16,
        <contenttweaker:precision_timing_arm> * 4,
        <contenttweaker:corrosion_resistant_crystal> * 12,
    ],
    <liquid:circuit_6> * 5,
    300.0
);

//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <stlpigmod:timing_circuit> * 1,
    <liquid:einstein_liquids> * 2000,
    1,
    [
        <stlpigmod:decay_star> * 32,
        <stlpigmod:unlimited_tunneling_cable> * 60,
        <contenttweaker:rainbow_metal_anchor> * 24,
        <stlpigmod:condensed_singularity> * 8,
        <contenttweaker:super_energy_exciter> * 16,
        <stellarlight:atom> * 52,
        <contenttweaker:metastable_suppressor> * 10,
        <contenttweaker:special_constrainer> * 28,
    ],
    <liquid:circuit_7> * 5,
    300.0
);

//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <stlpigmod:decay_circuit> * 1,
    <liquid:nv_all_protein> * 2000,
    1,
    [
        <contenttweaker:space_time_twisted_core> * 10,
        <contenttweaker:tentacle_copper_computing_crystal> * 6,
        <contenttweaker:heaven_star_capacitor> * 14,
        <contenttweaker:wetware_substrate> * 20,
        <contenttweaker:absolute_zero_cooler> * 60,
        <contenttweaker:hyper_pressure_blazing_rock_heat_pump> * 28,
        <contenttweaker:sweetener_crystal_coil> * 12,
        <contenttweaker:final_engine> * 4,
    ],
    <liquid:circuit_8> * 5,
    300.0
);

//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <stlpigmod:bio_circuit> * 1,
    <liquid:origin_liquids> * 2000,
    1,
    [
        <contenttweaker:micro_star_shaping_device> * 12,
        <contenttweaker:dystopia_chip> * 40,
        <contenttweaker:strong_gluon_binder_box> * 10,
        <stlpigmod:relativistic_heat_capacitor> * 28,
        <contenttweaker:stellar_piston> * 24,
        <contenttweaker:mix_cable_coil> * 64,
        <contenttweaker:quark_resonator> * 16,
        <contenttweaker:doublelunar_metal_stabilizer_core> * 4,
    ],
    <liquid:circuit_9> * 5,
    300.0
);

//
mods.stellarlightresurrection.recipe.CircuitAssembly.registerRecipe(
    <stlpigmod:original_circuit> * 1,
    <liquid:cosmic_crystal> * 2000,
    1,
    [
        <contenttweaker:spatial_crystal> * 36,
        <stlpigmod:semicured_escape_tesseract> * 16,
        <stlpigmod:supergravity_crystal> * 20,
        <stlpigmod:water_drop> * 2,
        <stlpigmod:monolithic_eye_of_universe> * 4,
        <stlpigmod:conway_life_time_carrier>*8 * 8,
        <ae2enhanced:conformal_invariant_charge> * 52,
        <stlpigmod:end_constrained_nebulium_controller> * 10,
    ],
    <liquid:circuit_x> * 5,
    300.0
);