#priority 7805

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var blendModule = VanillaFactory.createItem("blend_module");

blendModule.maxStackSize = 64;

blendModule.creativeTab = <creativetab:misc>;

blendModule.register();
