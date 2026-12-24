#priority 5144

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var general_module = VanillaFactory.createBlock("general_module", <blockmaterial:iron>);
general_module.fullBlock = true;
general_module.lightOpacity = 255;
general_module.translucent = false;
general_module.lightValue = 0.0;
general_module.blockHardness = 5.0;
general_module.blockResistance = 5.0;
general_module.toolClass = "pickaxe";
general_module.toolLevel = 4;
general_module.blockSoundType = <soundtype:metal>;
general_module.register();
