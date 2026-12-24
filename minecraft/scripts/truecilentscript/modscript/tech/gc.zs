import moretweaker.galacticraft.CircuitFabricator;
import moretweaker.galacticraft.Compressor;
import crafttweaker.item.IIngredient;


//
CircuitFabricator.add(<contenttweaker:au_wafer>*3, [<contenttweaker:au_crystal>, <ore:itemSilicon>, <ore:itemSilicon>, <minecraft:redstone>, <minecraft:comparator>]);

//
CircuitFabricator.add(<contenttweaker:jade_wafer>*3, [<aoa3:jade>, <ore:itemSilicon>, <ore:itemSilicon>, <minecraft:redstone>, <minecraft:comparator>]);

//
CircuitFabricator.add(<contenttweaker:sapphire_wafer>*3, [<aoa3:sapphire>, <ore:itemSilicon>, <ore:itemSilicon>, <minecraft:redstone>, <minecraft:comparator>]);

//
CircuitFabricator.add(<contenttweaker:amethyst_wafer>*3, [<aoa3:amethyst>, <ore:itemSilicon>, <ore:itemSilicon>, <minecraft:redstone>, <minecraft:comparator>]);

//
CircuitFabricator.add(<contenttweaker:bloodstone_wafer>*3, [<aoa3:bloodstone>, <ore:itemSilicon>, <ore:itemSilicon>, <minecraft:redstone>, <minecraft:comparator>]);
//
CircuitFabricator.add(<contenttweaker:crystallite_wafer>*3, [<aoa3:crystallite>, <ore:itemSilicon>, <ore:itemSilicon>, <minecraft:redstone>, <minecraft:comparator>]);
//
CircuitFabricator.add(<contenttweaker:beryl_wafer>*3, [<stellarlightresurrection:beryl>, <ore:itemSilicon>, <ore:itemSilicon>, <minecraft:redstone>, <minecraft:comparator>]);

//
Compressor.remove(<extraplanets:tier8_items:3>);
Compressor.addShapeless(<extraplanets:tier8_items:3>, [<extraplanets:tier7_items:3>, <extraplanets:tier8_items:4>, <extraplanets:tier8_items:4>, <extraplanets:tier8_items:4>, <extraplanets:tier8_items:4>, <extraplanets:tier8_items:4>]);

//
Compressor.remove(<extraplanets:tier4_items:6>);
Compressor.addShapeless(<extraplanets:tier4_items:6>*3, [<stlpigmod:synthetic_crude_glassy_carbon>, <stlpigmod:synthetic_crude_glassy_carbon>, <stlpigmod:synthetic_crude_glassy_carbon>, <stlpigmod:synthetic_crude_glassy_carbon>, <stlpigmod:synthetic_crude_glassy_carbon>]);

//
Compressor.addShapeless(<extraadventure:tier11_items_rocket:4>, [<extraplanets:tier11_items:6>, <contenttweaker:colorful_diamond>, <contenttweaker:colorful_diamond>]);

//
Compressor.addShapeless(<extraadventure:tier11_items_rocket:3>, [<extraplanets:tier10_items:3>, <extraadventure:tier11_items_rocket:4>, <extraadventure:tier11_items_rocket:4>, <extraadventure:tier11_items_rocket:4>, <extraadventure:tier11_items_rocket:4>, <extraadventure:tier11_items_rocket:4>]);

//
Compressor.addShapeless(<extraadventure:tier12_items_rocket:3>, [<extraadventure:tier11_items_rocket:3>, <extraadventure:tier11_items_rocket:5>, <extraadventure:tier11_items_rocket:5>, <extraadventure:tier11_items_rocket:5>, <extraadventure:tier11_items_rocket:5>, <extraadventure:tier11_items_rocket:5>]);

//
Compressor.addShapeless(<extraadventure:tier11_items_rocket:5>, [<extraadventure:whitium_ingot>, <extraadventure:whitium_ingot>]);

//
Compressor.addShapeless(<extraadventure:tier12_items_rocket:4>, [<extraadventure:blackium_ingot>, <extraadventure:blackium_ingot>]);

//
Compressor.addShapeless(<extraadventure:tier12_items_rocket:5>, [<extraadventure:hawkingium_ingot>, <extraadventure:hawkingium_ingot>]);

//
Compressor.remove(<extraplanets:tier1_armor_layer>);
Compressor.remove(<extraplanets:tier2_armor_layer>);
Compressor.remove(<extraplanets:tier3_armor_layer>);
Compressor.remove(<extraplanets:tier4_armor_layer>);
Compressor.addShapeless(<extraplanets:tier1_armor_layer>, [<ore:blockAluminum>, <ore:blockAluminum>, <ore:blockAluminum>, <ore:blockAluminum>]);
Compressor.addShapeless(<extraplanets:tier2_armor_layer>, [<galacticraftplanets:asteroids_block:7>, <galacticraftplanets:asteroids_block:7>, <galacticraftplanets:asteroids_block:7>, <galacticraftplanets:asteroids_block:7>]);
Compressor.addShapeless(<extraplanets:tier3_armor_layer>, [<extraplanets:jupiter:8>, <extraplanets:jupiter:8>, <extraplanets:jupiter:8>, <extraplanets:jupiter:8>]);
Compressor.addShapeless(<extraplanets:tier4_armor_layer>, [<extraplanets:neptune:7>, <extraplanets:neptune:7>, <extraplanets:neptune:7>, <extraplanets:neptune:7>]);
