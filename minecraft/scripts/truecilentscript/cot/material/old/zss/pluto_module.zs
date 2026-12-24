#priority 5151

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var pluto_module = VanillaFactory.createBlock("pluto_module", <blockmaterial:iron>);
pluto_module.fullBlock = true;
pluto_module.lightOpacity = 255;
pluto_module.translucent = false;
pluto_module.lightValue = 0.0;
pluto_module.blockHardness = 5.0;
pluto_module.blockResistance = 5.0;
pluto_module.toolClass = "pickaxe";
pluto_module.toolLevel = 4;
pluto_module.blockSoundType = <soundtype:metal>;
pluto_module.register();