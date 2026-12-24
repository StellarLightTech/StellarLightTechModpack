#priority 4820

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Fluid;

import mods.contenttweaker.Color;

// circuit_0 — PCB 墨绿色（铜绿 + PCB 板色）
var circuit_0 = VanillaFactory.createFluid("circuit_0", Color.fromHex("234F34"));
circuit_0.fillSound = <soundevent:block.anvil.place>;
circuit_0.register();

// circuit_1 — 银白色
var circuit_1 = VanillaFactory.createFluid("circuit_1", Color.fromHex("C0C0C0"));
circuit_1.fillSound = <soundevent:block.anvil.place>;
circuit_1.register();

// circuit_2 — 蓝灰银白色
var circuit_2 = VanillaFactory.createFluid("circuit_2", Color.fromHex("B8C5D6"));
circuit_2.fillSound = <soundevent:block.anvil.place>;
circuit_2.register();

// circuit_3 — 金属蓝色
var circuit_3 = VanillaFactory.createFluid("circuit_3", Color.fromHex("3D5A80"));
circuit_3.fillSound = <soundevent:block.anvil.place>;
circuit_3.register();

// circuit_4 — 金属紫色
var circuit_4 = VanillaFactory.createFluid("circuit_4", Color.fromHex("7B4B94"));
circuit_4.fillSound = <soundevent:block.anvil.place>;
circuit_4.register();

// circuit_5 — 黑色
var circuit_5 = VanillaFactory.createFluid("circuit_5", Color.fromHex("1A1A1A"));
circuit_5.fillSound = <soundevent:block.anvil.place>;
circuit_5.register();

// circuit_6 — 橙黄色
var circuit_6 = VanillaFactory.createFluid("circuit_6", Color.fromHex("F5A623"));
circuit_6.fillSound = <soundevent:block.anvil.place>;
circuit_6.register();

// circuit_7 — 黑绿色
var circuit_7 = VanillaFactory.createFluid("circuit_7", Color.fromHex("1F3A2C"));
circuit_7.fillSound = <soundevent:block.anvil.place>;
circuit_7.register();

// circuit_8 — 肉色
var circuit_8 = VanillaFactory.createFluid("circuit_8", Color.fromHex("F4C2A1"));
circuit_8.fillSound = <soundevent:block.anvil.place>;
circuit_8.register();

// circuit_9 — 海蓝色
var circuit_9 = VanillaFactory.createFluid("circuit_9", Color.fromHex("1B6B93"));
circuit_9.fillSound = <soundevent:block.anvil.place>;
circuit_9.register();

// circuit_x — 水晶蓝白色
var circuit_x= VanillaFactory.createFluid("circuit_x", Color.fromHex("E0F4FF"));
circuit_x.fillSound = <soundevent:block.anvil.place>;
circuit_x.register();

// circuit_y — 星空色（深空蓝紫）
var circuit_y = VanillaFactory.createFluid("circuit_y", Color.fromHex("251A45"));
circuit_y.fillSound = <soundevent:block.anvil.place>;
circuit_y.register();

// circuit_z — 雨天景色（冷灰蓝）
var circuit_z = VanillaFactory.createFluid("circuit_z", Color.fromHex("576E84"));
circuit_z.fillSound = <soundevent:block.anvil.place>;
circuit_z.register();
