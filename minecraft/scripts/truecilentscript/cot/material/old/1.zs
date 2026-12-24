#priority 4200

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var IngotXeraphinite = VanillaFactory.createItem("Ingot_Xeraphinite");

IngotXeraphinite.maxStackSize = 64;

IngotXeraphinite.creativeTab = <creativetab:misc>;

IngotXeraphinite.register();

