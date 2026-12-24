#priority 5140

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var asteroid_belt_module = VanillaFactory.createBlock("asteroid_belt_module", <blockmaterial:iron>);
asteroid_belt_module.fullBlock = true;
asteroid_belt_module.lightOpacity = 255;
asteroid_belt_module.translucent = false;
asteroid_belt_module.lightValue = 0.0;
asteroid_belt_module.blockHardness = 5.0;
asteroid_belt_module.blockResistance = 5.0;
asteroid_belt_module.toolClass = "pickaxe";
asteroid_belt_module.toolLevel = 4;
asteroid_belt_module.blockSoundType = <soundtype:metal>;
asteroid_belt_module.register();

