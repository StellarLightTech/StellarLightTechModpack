#priority 5154

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var special_module = VanillaFactory.createBlock("special_module", <blockmaterial:iron>);
special_module.fullBlock = true;
special_module.lightOpacity = 255;
special_module.translucent = false;
special_module.lightValue = 0.0;
special_module.blockHardness = 5.0;
special_module.blockResistance = 5.0;
special_module.toolClass = "pickaxe";
special_module.toolLevel = 4;
special_module.blockSoundType = <soundtype:metal>;
special_module.register();