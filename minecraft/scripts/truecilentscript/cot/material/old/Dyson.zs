#priority 4255

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;

//
var dyson_sphere_a = VanillaFactory.createItem("dyson_sphere_a");
dyson_sphere_a.maxStackSize = 4;
dyson_sphere_a.rarity = "rare";
dyson_sphere_a.creativeTab = <creativetab:misc>;
dyson_sphere_a.register();

//
var dyson_sphere_b = VanillaFactory.createItem("dyson_sphere_b");
dyson_sphere_b.maxStackSize = 4;
dyson_sphere_b.rarity = "rare";
dyson_sphere_b.creativeTab = <creativetab:misc>;
dyson_sphere_b.register();

//
var dyson_sphere_c = VanillaFactory.createItem("dyson_sphere_c");
dyson_sphere_c.maxStackSize = 4;
dyson_sphere_c.rarity = "rare";
dyson_sphere_c.creativeTab = <creativetab:misc>;
dyson_sphere_c.register();

//
var dyson_sphere_d = VanillaFactory.createItem("dyson_sphere_d");
dyson_sphere_d.maxStackSize = 4;
dyson_sphere_d.rarity = "rare";
dyson_sphere_d.creativeTab = <creativetab:misc>;
dyson_sphere_d.register();


//
var plusin_speed = VanillaFactory.createItem("plusin_speed");
plusin_speed.maxStackSize = 64;
plusin_speed.creativeTab = <creativetab:misc>;
plusin_speed.register();


//
var floppy_disk = VanillaFactory.createItem("floppy_disk");
floppy_disk.maxStackSize = 64;
floppy_disk.creativeTab = <creativetab:misc>;
floppy_disk.register();
