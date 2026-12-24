#priority 5147

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var mars_module = VanillaFactory.createBlock("mars_module", <blockmaterial:iron>);
mars_module.fullBlock = true;
mars_module.lightOpacity = 255;
mars_module.translucent = false;
mars_module.lightValue = 0.0;
mars_module.blockHardness = 5.0;
mars_module.blockResistance = 5.0;
mars_module.toolClass = "pickaxe";
mars_module.toolLevel = 4;
mars_module.blockSoundType = <soundtype:metal>;
mars_module.register();