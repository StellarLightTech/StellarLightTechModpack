#priority 4203

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;



var Skymetal = VanillaFactory.createItem("Sky_metal");

Skymetal.maxStackSize = 64;

Skymetal.creativeTab = <creativetab:misc>;

Skymetal.register();

