#priority 5145

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var jupiter_module = VanillaFactory.createBlock("jupiter_module", <blockmaterial:iron>);
jupiter_module.fullBlock = true;
jupiter_module.lightOpacity = 255;
jupiter_module.translucent = false;
jupiter_module.lightValue = 0.0;
jupiter_module.blockHardness = 5.0;
jupiter_module.blockResistance = 5.0;
jupiter_module.toolClass = "pickaxe";
jupiter_module.toolLevel = 4;
jupiter_module.blockSoundType = <soundtype:metal>;
jupiter_module.register();