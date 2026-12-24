#priority 4235

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var small_singularity = VanillaFactory.createItem("small_singularity");
small_singularity.maxStackSize = 64;
small_singularity.creativeTab = <creativetab:misc>;
small_singularity.register();
