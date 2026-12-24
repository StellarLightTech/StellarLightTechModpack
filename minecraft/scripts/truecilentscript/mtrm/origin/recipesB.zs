recipes.remove(<industrialforegoing:villager_trade_exchanger>);

mods.avaritia.Compressor.add("AuroraSingularity",<contenttweaker:unstable_aurora_crystal>,350,<contenttweaker:au_crystal>);

recipes.addShaped("BlendModule", <contenttweaker:blend_module>,
 [[<ic2:crafting:2>,<extraplanets:tier4_items:4>,<ic2:crafting:2>],
  [<extraplanets:tier4_items:4>,<mets:super_circuit>,<extraplanets:tier4_items:4>],
  [<ic2:crafting:2>,<extraplanets:tier4_items:4>,<ic2:crafting:2>]]);

recipes.addShaped("FourEleDust", <contenttweaker:four_ele_dust>,
 [[<thermalfoundation:material:1024>,<appliedenergistics2:material:45>,<thermalfoundation:material:1025>],
  [<appliedenergistics2:material:45>,<stellarlightresurrection:netherite_scrap>,<appliedenergistics2:material:45>],
  [<thermalfoundation:material:1027>,<appliedenergistics2:material:45>,<thermalfoundation:material:1026>]]);

mods.nuclearcraft.infuser.addRecipe(
    [<enderio:block_fused_quartz>*1, <liquid:auroral_fluid>*1000, <twilightforest:auroralized_glass>*1, 80, 80, 0]);

<ore:ingotUranium>.remove(<bigreactors:ingotyellorium>);

// travel update
recipes.remove(<extrautils2:resonator>);
recipes.remove(<extrautils2:machine>.withTag({Type: "extrautils2:generator_overclock"}));
mods.extrautils2.Resonator.remove(<extrautils2:ingredients:13>);

recipes.addShaped("Exu2Overclock", <extrautils2:machine>.withTag({Type: "extrautils2:generator_overclock"}),
 [[<extrautils2:opinium:8>,<ic2:upgrade>,<extrautils2:opinium:8>],
  [<mekanism:speedupgrade>,<extrautils2:machine>.withTag({Type: "extrautils2:generator"}),<mekanism:speedupgrade>],
  [<moreplates:evil_infused_iron_gear>,<ic2:upgrade>,<moreplates:evil_infused_iron_gear>]]);

mods.extrautils2.Resonator.add(<extrautils2:ingredients:13>, <avaritia:singularity:3>*4, 100100);