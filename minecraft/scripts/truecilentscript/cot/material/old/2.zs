#priority 4201

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var CoreXeraphinite = VanillaFactory.createItem("Xeraphinite_core");

CoreXeraphinite.maxStackSize = 64;

CoreXeraphinite.creativeTab = <creativetab:misc>;

CoreXeraphinite.register();

