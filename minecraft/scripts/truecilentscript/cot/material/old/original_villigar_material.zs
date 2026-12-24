#priority 7701

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var originalVilligarMaterial = VanillaFactory.createItem("original_villigar_material");

originalVilligarMaterial.glowing = true;

originalVilligarMaterial.maxStackSize = 64;

originalVilligarMaterial.creativeTab = <creativetab:misc>;

originalVilligarMaterial.register();

