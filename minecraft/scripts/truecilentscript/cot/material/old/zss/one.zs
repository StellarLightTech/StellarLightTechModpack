#priority 7801

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var one = VanillaFactory.createItem("one");

one.maxStackSize = 1;

one.creativeTab = <creativetab:misc>;

one.register();

