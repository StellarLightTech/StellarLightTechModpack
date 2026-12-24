#priority 4236

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;
import mods.contenttweaker.Item;


//
var Memories = VanillaFactory.createItem("Memories");
Memories.maxStackSize = 64;
Memories.creativeTab = <creativetab:misc>;
Memories.rarity = "epic";
Memories.register();


//
var artificial_blood = VanillaFactory.createItem("artificial_blood");
artificial_blood.maxStackSize = 64;
artificial_blood.creativeTab = <creativetab:misc>;
artificial_blood.rarity = "epic";
artificial_blood.register();

//
var dark_singularity = VanillaFactory.createItem("dark_singularity");
dark_singularity.maxStackSize = 64;
dark_singularity.creativeTab = <creativetab:misc>;
dark_singularity.rarity = "epic";
dark_singularity.register();

//
var super_stone = VanillaFactory.createItem("super_stone");
super_stone.maxStackSize = 64;
super_stone.creativeTab = <creativetab:misc>;
super_stone.rarity = "epic";
super_stone.register();

//
var origin_dust = VanillaFactory.createItem("origin_dust");
origin_dust.maxStackSize = 64;
origin_dust.creativeTab = <creativetab:misc>;
origin_dust.rarity = "rare";
origin_dust.register();

//
var origin_ingot = VanillaFactory.createItem("origin_ingot");
origin_ingot.maxStackSize = 64;
origin_ingot.creativeTab = <creativetab:misc>;
origin_ingot.rarity = "rare";
origin_ingot.register();

//
var origin_block = VanillaFactory.createBlock("origin_block", <blockmaterial:iron>);
origin_block.fullBlock = true;
origin_block.lightOpacity = 255;
origin_block.translucent = false;
origin_block.lightValue = 0.0;
origin_block.blockHardness = 5.0;
origin_block.blockResistance = 5.0;
origin_block.toolClass = "pickaxe";
origin_block.toolLevel = 4;
origin_block.blockSoundType = <soundtype:metal>;
origin_block.register();

//
var dystopia_dust = VanillaFactory.createItem("dystopia_dust");
dystopia_dust.maxStackSize = 64;
dystopia_dust.creativeTab = <creativetab:misc>;
dystopia_dust.rarity = "rare";
dystopia_dust.register();

//
var dystopia_ingot = VanillaFactory.createItem("dystopia_ingot");
dystopia_ingot.maxStackSize = 64;
dystopia_ingot.creativeTab = <creativetab:misc>;
dystopia_ingot.rarity = "rare";
dystopia_ingot.register();

//
var dystopia_block = VanillaFactory.createBlock("dystopia_block", <blockmaterial:iron>);
dystopia_block.fullBlock = true;
dystopia_block.lightOpacity = 255;
dystopia_block.translucent = false;
dystopia_block.lightValue = 0.0;
dystopia_block.blockHardness = 5.0;
dystopia_block.blockResistance = 5.0;
dystopia_block.toolClass = "pickaxe";
dystopia_block.toolLevel = 4;
dystopia_block.blockSoundType = <soundtype:metal>;
dystopia_block.register();

//
var uu_metal = VanillaFactory.createItem("uu_metal");
uu_metal.maxStackSize = 64;
uu_metal.creativeTab = <creativetab:misc>;
uu_metal.register();

//
var chaotic_metal = VanillaFactory.createItem("chaotic_metal");
chaotic_metal.maxStackSize = 64;
chaotic_metal.creativeTab = <creativetab:misc>;
chaotic_metal.register();

//
var draconic_metal = VanillaFactory.createItem("draconic_metal");
draconic_metal.maxStackSize = 64;
draconic_metal.creativeTab = <creativetab:misc>;
draconic_metal.register();

//
var wyvern_metal = VanillaFactory.createItem("wyvern_metal");
wyvern_metal.maxStackSize = 64;
wyvern_metal.creativeTab = <creativetab:misc>;
wyvern_metal.register();

//
var primal_metal = VanillaFactory.createItem("primal_metal");
primal_metal.maxStackSize = 64;
primal_metal.creativeTab = <creativetab:misc>;
primal_metal.register();

//
var memories_ingot = VanillaFactory.createItem("memories_ingot");
memories_ingot.maxStackSize = 64;
memories_ingot.creativeTab = <creativetab:misc>;
memories_ingot.register();

// 压缩中子锭
var compressed_neutron_ingot = VanillaFactory.createItem("compressed_neutron_ingot");
compressed_neutron_ingot.maxStackSize = 64;
compressed_neutron_ingot.creativeTab = <creativetab:misc>;
compressed_neutron_ingot.register();

// 翡翠芯片物品注册
var jade_chip = VanillaFactory.createItem("jade_chip");
jade_chip.maxStackSize = 64;
jade_chip.creativeTab = <creativetab:misc>;
jade_chip.rarity = "rare";
jade_chip.register();

// 基岩芯片物品注册
var bedrock_chip = VanillaFactory.createItem("bedrock_chip");
bedrock_chip.maxStackSize = 64;
bedrock_chip.creativeTab = <creativetab:misc>;
bedrock_chip.rarity = "rare";
bedrock_chip.register();