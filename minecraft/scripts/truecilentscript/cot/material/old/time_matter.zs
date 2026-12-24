#priority 7803

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
for i in 0 to 6 {

    var time_matter = VanillaFactory.createItem("time_matter_" ~ i);
    time_matter.maxStackSize = 64;
    time_matter.glowing = true;
    time_matter.creativeTab = <creativetab:misc>;
    time_matter.register();

}


