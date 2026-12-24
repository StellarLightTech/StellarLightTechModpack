#priority 5141

#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var black_hole_module = VanillaFactory.createBlock("black_hole_module", <blockmaterial:iron>);
black_hole_module.fullBlock = true;
black_hole_module.lightOpacity = 255;
black_hole_module.translucent = false;
black_hole_module.lightValue = 0.0;
black_hole_module.blockHardness = 5.0;
black_hole_module.blockResistance = 5.0;
black_hole_module.toolClass = "pickaxe";
black_hole_module.toolLevel = 4;
black_hole_module.blockSoundType = <soundtype:metal>;
black_hole_module.register();