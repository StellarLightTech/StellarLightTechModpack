#priority 4800

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Fluid;

import mods.contenttweaker.Color;

//ccc
var turbine_etching_solution = VanillaFactory.createFluid("turbine_etching_solution", Color.fromHex("6C8E9C"));
turbine_etching_solution.fillSound = <soundevent:block.anvil.place>;
turbine_etching_solution.register();

//ddd
var anmony_v_luoride = VanillaFactory.createFluid("anmony_v_luoride", Color.fromHex("ABB8D6"));
anmony_v_luoride.fillSound = <soundevent:block.anvil.place>;
anmony_v_luoride.register();

//eee
var concentrated_anmony= VanillaFactory.createFluid("concentrated_anmony", Color.fromHex("ADD8E6"));
concentrated_anmony.fillSound = <soundevent:block.anvil.place>;
concentrated_anmony.register();

//
var fatty_acid_stock = VanillaFactory.createFluid("fatty_acid_stock", Color.fromHex("C2932E"));
fatty_acid_stock.fillSound = <soundevent:block.anvil.place>;
fatty_acid_stock.density = 1000;
fatty_acid_stock.register();

//ccc
var cl2_pure = VanillaFactory.createFluid("cl2_pure", Color.fromHex("C5F0AF"));
cl2_pure.fillSound = <soundevent:block.anvil.place>;
cl2_pure.gaseous = true;
cl2_pure.density = 50;
cl2_pure.register();

//ddd
var anmony_iii_chlorine = VanillaFactory.createFluid("anmony_iii_chlorine", Color.fromHex("7FFFD4"));
anmony_iii_chlorine.fillSound = <soundevent:block.anvil.place>;
anmony_iii_chlorine.density = 115;
anmony_iii_chlorine.register();

//eee
var anmony_v_chlorine = VanillaFactory.createFluid("anmony_v_chlorine", Color.fromHex("76EEC6"));
anmony_v_chlorine.fillSound = <soundevent:block.anvil.place>;
anmony_v_chlorine.density = 260;
anmony_v_chlorine.register();

//
var aviation_epoxy_toughened_resin = VanillaFactory.createFluid("aviation_epoxy_toughened_resin", Color.fromHex("E69500"));
aviation_epoxy_toughened_resin.fillSound = <soundevent:block.anvil.place>;
aviation_epoxy_toughened_resin.density = 1150;
aviation_epoxy_toughened_resin.register();

//ccc
var fusion_catalyzer = VanillaFactory.createFluid("fusion_catalyzer", Color.fromHex("EDEEFC"));
fusion_catalyzer.fillSound = <soundevent:block.anvil.place>;
fusion_catalyzer.temperature = 450000;
fusion_catalyzer.register();

//cccc
var hot_fluid = VanillaFactory.createFluid("hot_fluid", Color.fromHex("FFFFFF"));
hot_fluid.fillSound = <soundevent:block.anvil.place>;
hot_fluid.temperature = 20000;
hot_fluid.gaseous = true;
hot_fluid.density = 4800;
hot_fluid.register();

//cccc
var auroral_fluid = VanillaFactory.createFluid("auroral_fluid", Color.fromHex("5BD3EB"));
auroral_fluid.fillSound = <soundevent:block.anvil.place>;
auroral_fluid.temperature = 10;
auroral_fluid.density = 20;
auroral_fluid.register();

//cccc
var naquadah_tbu = VanillaFactory.createFluid("naquadah_tbu", Color.fromHex("5BEBC3"));
naquadah_tbu.fillSound = <soundevent:block.anvil.place>;
naquadah_tbu.temperature = 10;
naquadah_tbu.density = 20;
naquadah_tbu.register();

