#priority 4200

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Block;
import mods.contenttweaker.Item;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.oredict.IOreDictEntry;



// 气体存储组件 ME Gas Storage Component
var storage_component_gas_1k = VanillaFactory.createItem("storage_component_gas_1k");
storage_component_gas_1k.maxStackSize = 64;
storage_component_gas_1k.creativeTab = <creativetab:misc>;
storage_component_gas_1k.register();

var storage_component_gas_4k = VanillaFactory.createItem("storage_component_gas_4k");
storage_component_gas_4k.maxStackSize = 64;
storage_component_gas_4k.creativeTab = <creativetab:misc>;
storage_component_gas_4k.register();

var storage_component_gas_16k = VanillaFactory.createItem("storage_component_gas_16k");
storage_component_gas_16k.maxStackSize = 64;
storage_component_gas_16k.creativeTab = <creativetab:misc>;
storage_component_gas_16k.register();

var storage_component_gas_64k = VanillaFactory.createItem("storage_component_gas_64k");
storage_component_gas_64k.maxStackSize = 64;
storage_component_gas_64k.creativeTab = <creativetab:misc>;
storage_component_gas_64k.register();

var storage_component_gas_256k = VanillaFactory.createItem("storage_component_gas_256k");
storage_component_gas_256k.maxStackSize = 64;
storage_component_gas_256k.creativeTab = <creativetab:misc>;
storage_component_gas_256k.register();

var storage_component_gas_1024k = VanillaFactory.createItem("storage_component_gas_1024k");
storage_component_gas_1024k.maxStackSize = 64;
storage_component_gas_1024k.creativeTab = <creativetab:misc>;
storage_component_gas_1024k.register();

var storage_component_gas_4096k = VanillaFactory.createItem("storage_component_gas_4096k");
storage_component_gas_4096k.maxStackSize = 64;
storage_component_gas_4096k.creativeTab = <creativetab:misc>;
storage_component_gas_4096k.register();

// 流体存储组件 ME Fluid Storage Component
var storage_component_fluid_256k = VanillaFactory.createItem("storage_component_fluid_256k");
storage_component_fluid_256k.maxStackSize = 64;
storage_component_fluid_256k.creativeTab = <creativetab:misc>;
storage_component_fluid_256k.register();

var storage_component_fluid_1024k = VanillaFactory.createItem("storage_component_fluid_1024k");
storage_component_fluid_1024k.maxStackSize = 64;
storage_component_fluid_1024k.creativeTab = <creativetab:misc>;
storage_component_fluid_1024k.register();

var storage_component_fluid_4096k = VanillaFactory.createItem("storage_component_fluid_4096k");
storage_component_fluid_4096k.maxStackSize = 64;
storage_component_fluid_4096k.creativeTab = <creativetab:misc>;
storage_component_fluid_4096k.register();

// 物理存储组件 ME Physical Storage Component
var storage_component_physical_256k = VanillaFactory.createItem("storage_component_physical_256k");
storage_component_physical_256k.maxStackSize = 64;
storage_component_physical_256k.creativeTab = <creativetab:misc>;
storage_component_physical_256k.register();

var storage_component_physical_1024k = VanillaFactory.createItem("storage_component_physical_1024k");
storage_component_physical_1024k.maxStackSize = 64;
storage_component_physical_1024k.creativeTab = <creativetab:misc>;
storage_component_physical_1024k.register();

var storage_component_physical_4096k = VanillaFactory.createItem("storage_component_physical_4096k");
storage_component_physical_4096k.maxStackSize = 64;
storage_component_physical_4096k.creativeTab = <creativetab:misc>;
storage_component_physical_4096k.register();

// 物理存储组件 MAX版 (原16384k已替换为max，完全改名)
var storage_component_physical_max = VanillaFactory.createItem("storage_component_physical_max");
storage_component_physical_max.maxStackSize = 64;
storage_component_physical_max.creativeTab = <creativetab:misc>;
storage_component_physical_max.register();