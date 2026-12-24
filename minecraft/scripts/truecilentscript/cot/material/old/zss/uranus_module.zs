#priority 5155

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var uranus_module = VanillaFactory.createBlock("uranus_module", <blockmaterial:iron>);
uranus_module.fullBlock = true;
uranus_module.lightOpacity = 255;
uranus_module.translucent = false;
uranus_module.lightValue = 0.0;
uranus_module.blockHardness = 5.0;
uranus_module.blockResistance = 5.0;
uranus_module.toolClass = "pickaxe";
uranus_module.toolLevel = 4;
uranus_module.blockSoundType = <soundtype:metal>;
uranus_module.register();