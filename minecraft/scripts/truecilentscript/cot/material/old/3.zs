#priority 4202

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;



var Seraphinite = VanillaFactory.createItem("Seraphinite");

Seraphinite.maxStackSize = 64;

Seraphinite.creativeTab = <creativetab:misc>;

Seraphinite.register();

