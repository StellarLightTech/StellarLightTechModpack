#priority 5149

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var moon_module = VanillaFactory.createBlock("moon_module", <blockmaterial:iron>);
moon_module.fullBlock = true;
moon_module.lightOpacity = 255;
moon_module.translucent = false;
moon_module.lightValue = 0.0;
moon_module.blockHardness = 5.0;
moon_module.blockResistance = 5.0;
moon_module.toolClass = "pickaxe";
moon_module.toolLevel = 4;
moon_module.blockSoundType = <soundtype:metal>;
moon_module.register();