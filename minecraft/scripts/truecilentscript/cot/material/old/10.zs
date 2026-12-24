#priority 4215

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;



//
var tier_six_singularity = VanillaFactory.createItem("tier_six_singularity");
tier_six_singularity.maxStackSize = 64;
tier_six_singularity.creativeTab = <creativetab:misc>;
tier_six_singularity.register();

//
var tier_four_singularity = VanillaFactory.createItem("tier_four_singularity");
tier_four_singularity.maxStackSize = 64;
tier_four_singularity.creativeTab = <creativetab:misc>;
tier_four_singularity.register();



