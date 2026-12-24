#priority 7802

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var unstableAuroraCrystal = VanillaFactory.createItem("unstable_aurora_crystal");

unstableAuroraCrystal.maxStackSize = 64;

unstableAuroraCrystal.glowing = true;

unstableAuroraCrystal.creativeTab = <creativetab:misc>;

unstableAuroraCrystal.register();

