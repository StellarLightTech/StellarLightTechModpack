#priority 7700

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var originalSquidMaterial = VanillaFactory.createItem("original_squid_material");

originalSquidMaterial.glowing = true;

originalSquidMaterial.maxStackSize = 64;

originalSquidMaterial.creativeTab = <creativetab:misc>;

originalSquidMaterial.register();

