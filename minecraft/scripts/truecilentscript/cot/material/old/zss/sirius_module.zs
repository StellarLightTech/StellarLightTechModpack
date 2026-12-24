#priority 5153

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var sirius_module = VanillaFactory.createBlock("sirius_module", <blockmaterial:iron>);
sirius_module.fullBlock = true;
sirius_module.lightOpacity = 255;
sirius_module.translucent = false;
sirius_module.lightValue = 0.0;
sirius_module.blockHardness = 5.0;
sirius_module.blockResistance = 5.0;
sirius_module.toolClass = "pickaxe";
sirius_module.toolLevel = 4;
sirius_module.blockSoundType = <soundtype:metal>;
sirius_module.register();