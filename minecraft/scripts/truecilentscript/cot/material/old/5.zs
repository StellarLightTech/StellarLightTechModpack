#priority 4204

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var Earthmetal = VanillaFactory.createItem("Earth_metal");
Earthmetal.maxStackSize = 64;
Earthmetal.creativeTab = <creativetab:misc>;
Earthmetal.register();

//
var EarthmetalP = VanillaFactory.createItem("Earth_metal_p");
EarthmetalP.maxStackSize = 64;
EarthmetalP.creativeTab = <creativetab:misc>;
EarthmetalP.register();

