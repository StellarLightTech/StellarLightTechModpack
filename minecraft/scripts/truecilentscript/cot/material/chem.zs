#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;

//
var cesium_carbonate = VanillaFactory.createItem("cesium_carbonate");
cesium_carbonate.maxStackSize = 64;
cesium_carbonate.creativeTab = <creativetab:misc>;
cesium_carbonate.register();

//
var crude_kevlar = VanillaFactory.createItem("crude_kevlar");
crude_kevlar.maxStackSize = 64;
crude_kevlar.creativeTab = <creativetab:misc>;
crude_kevlar.register();


//
var kevlar_plate = VanillaFactory.createItem("kevlar_plate");
kevlar_plate.maxStackSize = 64;
kevlar_plate.creativeTab = <creativetab:misc>;
kevlar_plate.register();


//
var latex_plate = VanillaFactory.createItem("latex_plate");
latex_plate.maxStackSize = 64;
latex_plate.creativeTab = <creativetab:misc>;
latex_plate.register();

//
var teflon_plate = VanillaFactory.createItem("teflon_plate");
teflon_plate.maxStackSize = 64;
teflon_plate.creativeTab = <creativetab:misc>;
teflon_plate.register();

//
var p_xylene = VanillaFactory.createItem("p_xylene");
p_xylene.maxStackSize = 64;
p_xylene.creativeTab = <creativetab:misc>;
p_xylene.register();

//
var potassium_permanganate = VanillaFactory.createItem("potassium_permanganate");
potassium_permanganate.maxStackSize = 64;
potassium_permanganate.creativeTab = <creativetab:misc>;
potassium_permanganate.register();

//
var singularity_gravity_controller = VanillaFactory.createItem("singularity_gravity_controller");
singularity_gravity_controller.maxStackSize = 64;
singularity_gravity_controller.creativeTab = <creativetab:misc>;
singularity_gravity_controller.register();

//
var potassium_chlorate = VanillaFactory.createItem("potassium_chlorate");
potassium_chlorate.maxStackSize = 64;
potassium_chlorate.creativeTab = <creativetab:misc>;
potassium_chlorate.register();

//
var antimony_trioxide = VanillaFactory.createItem("antimony_trioxide");
antimony_trioxide.maxStackSize = 64;
antimony_trioxide.creativeTab = <creativetab:misc>;
antimony_trioxide.register();

//
var antimony = VanillaFactory.createItem("antimony");
antimony.maxStackSize = 64;
antimony.creativeTab = <creativetab:misc>;
antimony.register();

// 不锈钢
var stainless_steel = VanillaFactory.createItem("stainless_steel");
stainless_steel.maxStackSize = 64;
stainless_steel.creativeTab = <creativetab:misc>;
stainless_steel.register();

// 铬锭
var chromium_ingot = VanillaFactory.createItem("chromium_ingot");
chromium_ingot.maxStackSize = 64;
chromium_ingot.creativeTab = <creativetab:misc>;
chromium_ingot.register();

// 碳纳米管
var carbon_nanotube = VanillaFactory.createItem("carbon_nanotube");
carbon_nanotube.maxStackSize = 64;
carbon_nanotube.creativeTab = <creativetab:misc>;
carbon_nanotube.register();

// 电路板基底
var circuit_board_substrate = VanillaFactory.createItem("circuit_board_substrate");
circuit_board_substrate.maxStackSize = 64;
circuit_board_substrate.creativeTab = <creativetab:misc>;
circuit_board_substrate.register();

// 基础芯片
var basic_chip = VanillaFactory.createItem("basic_chip");
basic_chip.maxStackSize = 64;
basic_chip.creativeTab = <creativetab:misc>;
basic_chip.register();

// 基础芯片组（新增）
var basic_chip_set = VanillaFactory.createItem("basic_chip_set");
basic_chip_set.maxStackSize = 64;
basic_chip_set.creativeTab = <creativetab:misc>;
basic_chip_set.register();

// 碘化芯片组
var iodinated_chip_set = VanillaFactory.createItem("iodinated_chip_set");
iodinated_chip_set.maxStackSize = 64;
iodinated_chip_set.creativeTab = <creativetab:misc>;
iodinated_chip_set.register();

// 磁性时钟（新增）
var magnetic_clock = VanillaFactory.createItem("magnetic_clock");
magnetic_clock.maxStackSize = 64;
magnetic_clock.creativeTab = <creativetab:misc>;
magnetic_clock.register();

// 磁性马达（新增）
var magnetic_motor = VanillaFactory.createItem("magnetic_motor");
magnetic_motor.maxStackSize = 64;
magnetic_motor.creativeTab = <creativetab:misc>;
magnetic_motor.register();

// 磁化钐测试基石模块（新增）
var magnetized_samarium_test_base_module = VanillaFactory.createItem("magnetized_samarium_test_base_module");
magnetized_samarium_test_base_module.maxStackSize = 64;
magnetized_samarium_test_base_module.creativeTab = <creativetab:misc>;
magnetized_samarium_test_base_module.register();

// 超能三钛锭
var super_tritanium_ingot = VanillaFactory.createItem("super_tritanium_ingot");
super_tritanium_ingot.maxStackSize = 64;
super_tritanium_ingot.creativeTab = <creativetab:misc>;
super_tritanium_ingot.register();

// 超能三钛块
var super_tritanium_block = VanillaFactory.createBlock("super_tritanium_block", <blockmaterial:iron>);
super_tritanium_block.fullBlock = true;
super_tritanium_block.lightOpacity = 255;
super_tritanium_block.translucent = false;
super_tritanium_block.lightValue = 0.0;
super_tritanium_block.blockHardness = 5.0;
super_tritanium_block.blockResistance = 5.0;
super_tritanium_block.toolClass = "pickaxe";
super_tritanium_block.toolLevel = 4;
super_tritanium_block.blockSoundType = <soundtype:metal>;
super_tritanium_block.register();

// 矿词核心
var liquid_oredict_core = VanillaFactory.createBlock("liquid_oredict_core", <blockmaterial:iron>);
liquid_oredict_core.fullBlock = true;
liquid_oredict_core.lightOpacity = 255;
liquid_oredict_core.translucent = false;
liquid_oredict_core.lightValue = 0.0;
liquid_oredict_core.blockHardness = 5.0;
liquid_oredict_core.blockResistance = 5.0;
liquid_oredict_core.toolClass = "pickaxe";
liquid_oredict_core.toolLevel = 2;
liquid_oredict_core.blockSoundType = <soundtype:metal>;
liquid_oredict_core.register();