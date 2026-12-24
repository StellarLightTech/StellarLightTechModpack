#priority 4225

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;

var caesium = VanillaFactory.createItem("caesium");
caesium.maxStackSize = 64;
caesium.creativeTab = <creativetab:misc>;
caesium.register();

var emerald_crude = VanillaFactory.createItem("emerald_crude");
emerald_crude.maxStackSize = 64;
emerald_crude.creativeTab = <creativetab:misc>;
emerald_crude.register();

