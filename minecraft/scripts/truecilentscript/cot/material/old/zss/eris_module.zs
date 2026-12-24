#priority 5143

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var eris_module = VanillaFactory.createBlock("eris_module", <blockmaterial:iron>);
eris_module.fullBlock = true;
eris_module.lightOpacity = 255;
eris_module.translucent = false;
eris_module.lightValue = 0.0;
eris_module.blockHardness = 5.0;
eris_module.blockResistance = 5.0;
eris_module.toolClass = "pickaxe";
eris_module.toolLevel = 4;
eris_module.blockSoundType = <soundtype:metal>;
eris_module.register();

