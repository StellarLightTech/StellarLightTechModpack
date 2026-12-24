#priority 5152

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var saturn_module = VanillaFactory.createBlock("saturn_module", <blockmaterial:iron>);
saturn_module.fullBlock = true;
saturn_module.lightOpacity = 255;
saturn_module.translucent = false;
saturn_module.lightValue = 0.0;
saturn_module.blockHardness = 5.0;
saturn_module.blockResistance = 5.0;
saturn_module.toolClass = "pickaxe";
saturn_module.toolLevel = 4;
saturn_module.blockSoundType = <soundtype:metal>;
saturn_module.register();