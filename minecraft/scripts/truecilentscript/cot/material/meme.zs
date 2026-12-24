#priority 5200

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var zhanglang = VanillaFactory.createItem("zhanglang");
zhanglang.maxStackSize = 64;
zhanglang.creativeTab = <creativetab:misc>;
zhanglang.register();

//
var mouse_block = VanillaFactory.createBlock("mouse_block", <blockmaterial:iron>);
mouse_block.fullBlock = true;
mouse_block.lightOpacity = 255;
mouse_block.translucent = false;
mouse_block.lightValue = 0.0;
mouse_block.blockHardness = 5.0;
mouse_block.blockResistance = 5.0;
mouse_block.toolClass = "pickaxe";
mouse_block.toolLevel = 2;
mouse_block.blockSoundType = <soundtype:metal>;
mouse_block.register();

//
var single_mouse = VanillaFactory.createBlock("single_mouse", <blockmaterial:iron>);
single_mouse.fullBlock = true;
single_mouse.lightOpacity = 255;
single_mouse.translucent = false;
single_mouse.lightValue = 0.0;
single_mouse.blockHardness = 5.0;
single_mouse.blockResistance = 5.0;
single_mouse.toolClass = "pickaxe";
single_mouse.toolLevel = 2;
single_mouse.blockSoundType = <soundtype:metal>;
single_mouse.register();

//
var mouseitem = VanillaFactory.createItem("mouseitem");
mouseitem.maxStackSize = 64;
mouseitem.creativeTab = <creativetab:misc>;
mouseitem.register();