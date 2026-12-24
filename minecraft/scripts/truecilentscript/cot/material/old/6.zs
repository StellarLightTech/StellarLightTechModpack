#priority 4205

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;


//bb
var parallel_neutron_collector_block = VanillaFactory.createBlock("parallel_neutron_collector_block", <blockmaterial:iron>);
parallel_neutron_collector_block.fullBlock = true;
parallel_neutron_collector_block.lightOpacity = 255;
parallel_neutron_collector_block.translucent = false;
parallel_neutron_collector_block.lightValue = 0.0;
parallel_neutron_collector_block.blockHardness = 5.0;
parallel_neutron_collector_block.blockResistance = 5.0;
parallel_neutron_collector_block.toolClass = "pickaxe";
parallel_neutron_collector_block.toolLevel = 2;
parallel_neutron_collector_block.blockSoundType = <soundtype:metal>;
parallel_neutron_collector_block.register();

//aa
var parallel_neutron_collector_core = VanillaFactory.createBlock("parallel_neutron_collector_core", <blockmaterial:iron>);
parallel_neutron_collector_core.fullBlock = true;
parallel_neutron_collector_core.lightOpacity = 255;
parallel_neutron_collector_core.translucent = false;
parallel_neutron_collector_core.lightValue = 0.0;
parallel_neutron_collector_core.blockHardness = 5.0;
parallel_neutron_collector_core.blockResistance = 5.0;
parallel_neutron_collector_core.toolClass = "pickaxe";
parallel_neutron_collector_core.toolLevel = 2;
parallel_neutron_collector_core.blockSoundType = <soundtype:metal>;
parallel_neutron_collector_core.register();
