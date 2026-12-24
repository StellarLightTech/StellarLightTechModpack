#priority 5148

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var mercury_module = VanillaFactory.createBlock("mercury_module", <blockmaterial:iron>);
mercury_module.fullBlock = true;
mercury_module.lightOpacity = 255;
mercury_module.translucent = false;
mercury_module.lightValue = 0.0;
mercury_module.blockHardness = 5.0;
mercury_module.blockResistance = 5.0;
mercury_module.toolClass = "pickaxe";
mercury_module.toolLevel = 4;
mercury_module.blockSoundType = <soundtype:metal>;
mercury_module.register();