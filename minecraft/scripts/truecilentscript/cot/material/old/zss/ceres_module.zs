#priority 5142

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var ceres_module = VanillaFactory.createBlock("ceres_module", <blockmaterial:iron>);
ceres_module.fullBlock = true;
ceres_module.lightOpacity = 255;
ceres_module.translucent = false;
ceres_module.lightValue = 0.0;
ceres_module.blockHardness = 5.0;
ceres_module.blockResistance = 5.0;
ceres_module.toolClass = "pickaxe";
ceres_module.toolLevel = 4;
ceres_module.blockSoundType = <soundtype:metal>;
ceres_module.register();