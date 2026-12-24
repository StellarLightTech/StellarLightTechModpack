#priority 5225

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;
import mods.contenttweaker.Block;

//
var stardata = VanillaFactory.createItem("stardata");
stardata.maxStackSize = 64;
stardata.creativeTab = <creativetab:misc>;
stardata.register();

//
var colorful_block = VanillaFactory.createBlock("colorful_block", <blockmaterial:iron>);
colorful_block.fullBlock = true;
colorful_block.lightOpacity = 255;
colorful_block.translucent = false;
colorful_block.lightValue = 5.0;
colorful_block.blockHardness = 5.0;
colorful_block.blockResistance = 5.0;
colorful_block.toolClass = "pickaxe";
colorful_block.toolLevel = 4;
colorful_block.blockSoundType = <soundtype:metal>;
colorful_block.register();

//
var biominer_core = VanillaFactory.createBlock("biominer_core", <blockmaterial:iron>);
biominer_core.fullBlock = true;
biominer_core.lightOpacity = 255;
biominer_core.translucent = false;
biominer_core.lightValue = 5.0;
biominer_core.blockHardness = 5.0;
biominer_core.blockResistance = 5.0;
biominer_core.toolClass = "pickaxe";
biominer_core.toolLevel = 3;
biominer_core.blockSoundType = <soundtype:metal>;
biominer_core.register();

//
var carbon_fiber = VanillaFactory.createItem("carbon_fiber");
carbon_fiber.maxStackSize = 64;
carbon_fiber.creativeTab = <creativetab:misc>;
carbon_fiber.register();

//
var carbon_fiber_bundle = VanillaFactory.createItem("carbon_fiber_bundle");
carbon_fiber_bundle.maxStackSize = 64;
carbon_fiber_bundle.creativeTab = <creativetab:misc>;
carbon_fiber_bundle.register();

//
var carbon_fiber_strip = VanillaFactory.createItem("carbon_fiber_strip");
carbon_fiber_strip.maxStackSize = 64;
carbon_fiber_strip.creativeTab = <creativetab:misc>;
carbon_fiber_strip.register();

//
var carbon_tungsten_fiber = VanillaFactory.createItem("carbon_tungsten_fiber");
carbon_tungsten_fiber.maxStackSize = 64;
carbon_tungsten_fiber.creativeTab = <creativetab:misc>;
carbon_tungsten_fiber.register();

//
var strengthened_tungsten_plate = VanillaFactory.createItem("strengthened_tungsten_plate");
strengthened_tungsten_plate.maxStackSize = 64;
strengthened_tungsten_plate.creativeTab = <creativetab:misc>;
strengthened_tungsten_plate.register();

//
var colorful_prism_i = VanillaFactory.createItem("colorful_prism_i");
colorful_prism_i.maxStackSize = 64;
colorful_prism_i.creativeTab = <creativetab:misc>;
colorful_prism_i.register();

//
var selenadium = VanillaFactory.createItem("selenadium");
selenadium.maxStackSize = 64;
selenadium.creativeTab = <creativetab:misc>;
selenadium.rarity = "epic";
selenadium.register();

//
var colorful_prism = VanillaFactory.createBlock("colorful_prism", <blockmaterial:iron>);
colorful_prism.fullBlock = true;
colorful_prism.lightOpacity = 255;
colorful_prism.translucent = false;
colorful_prism.lightValue = 15.0;
colorful_prism.blockHardness = 5.0;
colorful_prism.blockResistance = 5.0;
colorful_prism.toolClass = "pickaxe";
colorful_prism.toolLevel = 2;
colorful_prism.blockSoundType = <soundtype:metal>;
colorful_prism.register();

//
var apatite_dust = VanillaFactory.createItem("apatite_dust");
apatite_dust.maxStackSize = 64;
apatite_dust.creativeTab = <creativetab:misc>;
apatite_dust.register();

//
var chromium_oxide_dust = VanillaFactory.createItem("chromium_oxide_dust");
chromium_oxide_dust.maxStackSize = 64;
chromium_oxide_dust.creativeTab = <creativetab:misc>;
chromium_oxide_dust.register();

//
var polybenzimidazole_ingot = VanillaFactory.createItem("polybenzimidazole_ingot");
polybenzimidazole_ingot.maxStackSize = 64;
polybenzimidazole_ingot.creativeTab = <creativetab:misc>;
polybenzimidazole_ingot.register();

//
var aluminum_3003_anti_rust = VanillaFactory.createItem("aluminum_3003_anti_rust");
aluminum_3003_anti_rust.maxStackSize = 64;
aluminum_3003_anti_rust.creativeTab = <creativetab:misc>;
aluminum_3003_anti_rust.register();

//
var aviation_structural_adhesive = VanillaFactory.createItem("aviation_structural_adhesive");
aviation_structural_adhesive.maxStackSize = 64;
aviation_structural_adhesive.creativeTab = <creativetab:misc>;
aviation_structural_adhesive.register();
