#priority 5146

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var kepler_module = VanillaFactory.createBlock("kepler_module", <blockmaterial:iron>);
kepler_module.fullBlock = true;
kepler_module.lightOpacity = 255;
kepler_module.translucent = false;
kepler_module.lightValue = 0.0;
kepler_module.blockHardness = 5.0;
kepler_module.blockResistance = 5.0;
kepler_module.toolClass = "pickaxe";
kepler_module.toolLevel = 4;
kepler_module.blockSoundType = <soundtype:metal>;
kepler_module.register();
