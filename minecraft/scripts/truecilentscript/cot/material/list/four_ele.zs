#priority 7807

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var fourEleGem = VanillaFactory.createItem("four_ele_gem");
fourEleGem.maxStackSize = 64;
fourEleGem.rarity = "UNCOMMON";
fourEleGem.creativeTab = <creativetab:misc>;
fourEleGem.register();


var fourEleDust = VanillaFactory.createItem("four_ele_dust");
fourEleDust.maxStackSize = 64;
fourEleDust.rarity = "UNCOMMON";
fourEleDust.creativeTab = <creativetab:misc>;
fourEleDust.register();