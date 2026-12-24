#priority 5156

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var venus_module = VanillaFactory.createBlock("venus_module", <blockmaterial:iron>);
venus_module.fullBlock = true;
venus_module.lightOpacity = 255;
venus_module.translucent = false;
venus_module.lightValue = 0.0;
venus_module.blockHardness = 5.0;
venus_module.blockResistance = 5.0;
venus_module.toolClass = "pickaxe";
venus_module.toolLevel = 4;
venus_module.blockSoundType = <soundtype:metal>;
venus_module.register();