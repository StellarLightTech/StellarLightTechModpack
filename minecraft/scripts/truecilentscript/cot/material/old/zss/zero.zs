#priority 7800

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var zero = VanillaFactory.createItem("zero");

zero.maxStackSize = 1;

zero.creativeTab = <creativetab:misc>;

zero.register();

