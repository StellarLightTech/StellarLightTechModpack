#priority 4820

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Fluid;

import mods.contenttweaker.Color;

// 银等离子体
var silver_plasma = VanillaFactory.createFluid("silver_plasma", Color.fromHex("E0E0E0"));
silver_plasma.fillSound = <soundevent:block.anvil.place>;
silver_plasma.flowingLocation = "contenttweaker:fluids/silver_plasma";
silver_plasma.stillLocation = "contenttweaker:fluids/silver_plasma";
silver_plasma.colorize = false;
silver_plasma.register();

// 氧等离子体
var oxygen_plasma = VanillaFactory.createFluid("oxygen_plasma", Color.fromHex("00E5FF"));
oxygen_plasma.fillSound = <soundevent:block.anvil.place>;
oxygen_plasma.flowingLocation = "contenttweaker:fluids/oxygen_plasma";
oxygen_plasma.stillLocation = "contenttweaker:fluids/oxygen_plasma";
oxygen_plasma.colorize = false;
oxygen_plasma.register();

// 钛等离子体
var titanium_plasma = VanillaFactory.createFluid("titanium_plasma", Color.fromHex("8C92AC"));
titanium_plasma.fillSound = <soundevent:block.anvil.place>;
titanium_plasma.flowingLocation = "contenttweaker:fluids/titanium_plasma";
titanium_plasma.stillLocation = "contenttweaker:fluids/titanium_plasma";
titanium_plasma.colorize = false;
titanium_plasma.register();

// 氩等离子体
var argon_plasma = VanillaFactory.createFluid("argon_plasma", Color.fromHex("8CB4FF"));
argon_plasma.fillSound = <soundevent:block.anvil.place>;
argon_plasma.flowingLocation = "contenttweaker:fluids/argon_plasma";
argon_plasma.stillLocation = "contenttweaker:fluids/argon_plasma";
argon_plasma.colorize = false;
argon_plasma.register();

// 铁等离子体
var iron_plasma = VanillaFactory.createFluid("iron_plasma", Color.fromHex("E0C8A0"));
iron_plasma.fillSound = <soundevent:block.anvil.place>;
iron_plasma.flowingLocation = "contenttweaker:fluids/iron_plasma";
iron_plasma.stillLocation = "contenttweaker:fluids/iron_plasma";
iron_plasma.colorize = false;
iron_plasma.register();

// 硫等离子体
var sulfur_plasma = VanillaFactory.createFluid("sulfur_plasma", Color.fromHex("FFFF00"));
sulfur_plasma.fillSound = <soundevent:block.anvil.place>;
sulfur_plasma.flowingLocation = "contenttweaker:fluids/sulfur_plasma";
sulfur_plasma.stillLocation = "contenttweaker:fluids/sulfur_plasma";
sulfur_plasma.colorize = false;
sulfur_plasma.register();

// 硼等离子体
var boron_plasma = VanillaFactory.createFluid("boron_plasma", Color.fromHex("99CC00"));
boron_plasma.fillSound = <soundevent:block.anvil.place>;
boron_plasma.flowingLocation = "contenttweaker:fluids/boron_plasma";
boron_plasma.stillLocation = "contenttweaker:fluids/boron_plasma";
boron_plasma.colorize = false;
boron_plasma.register();

// 氮等离子体
var nitrogen_plasma = VanillaFactory.createFluid("nitrogen_plasma", Color.fromHex("33CCFF"));
nitrogen_plasma.fillSound = <soundevent:block.anvil.place>;
nitrogen_plasma.flowingLocation = "contenttweaker:fluids/nitrogen_plasma";
nitrogen_plasma.stillLocation = "contenttweaker:fluids/nitrogen_plasma";
nitrogen_plasma.colorize = false;
nitrogen_plasma.register();

// 钠等离子体
var sodium_plasma = VanillaFactory.createFluid("sodium_plasma", Color.fromHex("FFD700"));
sodium_plasma.fillSound = <soundevent:block.anvil.place>;
sodium_plasma.flowingLocation = "contenttweaker:fluids/sodium_plasma";
sodium_plasma.stillLocation = "contenttweaker:fluids/sodium_plasma";
sodium_plasma.colorize = false;
sodium_plasma.register();