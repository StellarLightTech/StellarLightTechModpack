#priority 4908

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;


//aaa
var circuit_block = VanillaFactory.createBlock("circuit_block", <blockmaterial:iron>);
circuit_block.fullBlock = true;
circuit_block.lightOpacity = 255;
circuit_block.translucent = false;
circuit_block.lightValue = 0.0;
circuit_block.blockHardness = 5.0;
circuit_block.blockResistance = 5.0;
circuit_block.toolClass = "pickaxe";
circuit_block.toolLevel = 2;
circuit_block.blockSoundType = <soundtype:metal>;
circuit_block.register();


//aaaa
var circuit_core = VanillaFactory.createBlock("circuit_core", <blockmaterial:iron>);
circuit_core.fullBlock = true;
circuit_core.lightOpacity = 255;
circuit_core.translucent = false;
circuit_core.lightValue = 0.0;
circuit_core.blockHardness = 5.0;
circuit_core.blockResistance = 5.0;
circuit_core.toolClass = "pickaxe";
circuit_core.toolLevel = 2;
circuit_core.blockSoundType = <soundtype:metal>;
circuit_core.register();


//aaaaa
var y_circuit = VanillaFactory.createBlock("y_circuit", <blockmaterial:iron>);
y_circuit.fullBlock = true;
y_circuit.lightOpacity = 255;
y_circuit.translucent = false;
y_circuit.lightValue = 0.0;
y_circuit.blockHardness = 5.0;
y_circuit.blockResistance = 5.0;
y_circuit.toolClass = "pickaxe";
y_circuit.toolLevel = 2;
y_circuit.blockSoundType = <soundtype:metal>;
y_circuit.register();


//aaaaaa
var x_circuit = VanillaFactory.createBlock("x_circuit", <blockmaterial:iron>);
x_circuit.fullBlock = true;
x_circuit.lightOpacity = 255;
x_circuit.translucent = false;
x_circuit.lightValue = 0.0;
x_circuit.blockHardness = 5.0;
x_circuit.blockResistance = 5.0;
x_circuit.toolClass = "pickaxe";
x_circuit.toolLevel = 2;
x_circuit.blockSoundType = <soundtype:metal>;
x_circuit.register();
