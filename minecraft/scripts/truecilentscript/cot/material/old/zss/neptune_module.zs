#priority 5150

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var neptune_module = VanillaFactory.createBlock("neptune_module", <blockmaterial:iron>);
neptune_module.fullBlock = true;
neptune_module.lightOpacity = 255;
neptune_module.translucent = false;
neptune_module.lightValue = 0.0;
neptune_module.blockHardness = 5.0;
neptune_module.blockResistance = 5.0;
neptune_module.toolClass = "pickaxe";
neptune_module.toolLevel = 4;
neptune_module.blockSoundType = <soundtype:metal>;
neptune_module.register();