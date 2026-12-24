#priority 4236

#loader contenttweaker

import mods.contenttweaker.VanillaFactory;

import mods.contenttweaker.Item;


//
var naquadah_chunk = VanillaFactory.createItem("naquadah_chunk");
naquadah_chunk.maxStackSize = 64;
naquadah_chunk.creativeTab = <creativetab:misc>;
naquadah_chunk.rarity = "epic";
naquadah_chunk.register();

//
var super_naquadah_chunk = VanillaFactory.createItem("super_naquadah_chunk");
super_naquadah_chunk.maxStackSize = 64;
super_naquadah_chunk.creativeTab = <creativetab:misc>;
super_naquadah_chunk.rarity = "epic";
super_naquadah_chunk.register();


//
var naquadah_dust = VanillaFactory.createItem("naquadah_dust");
naquadah_dust.maxStackSize = 64;
naquadah_dust.creativeTab = <creativetab:misc>;
naquadah_dust.rarity = "epic";
naquadah_dust.register();

//
var naquadah_ingot = VanillaFactory.createItem("naquadah_ingot");
naquadah_ingot.maxStackSize = 64;
naquadah_ingot.creativeTab = <creativetab:misc>;
naquadah_ingot.rarity = "epic";
naquadah_ingot.register();

//
var enrich_naquadah_dust = VanillaFactory.createItem("enrich_naquadah_dust");
enrich_naquadah_dust.maxStackSize = 64;
enrich_naquadah_dust.creativeTab = <creativetab:misc>;
enrich_naquadah_dust.rarity = "epic";
enrich_naquadah_dust.register();
