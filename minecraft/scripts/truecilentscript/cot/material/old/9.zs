#priority 4210

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;



//
var coil_out = VanillaFactory.createItem("coil_out");
coil_out.maxStackSize = 1;
coil_out.creativeTab = <creativetab:misc>;
coil_out.register();
