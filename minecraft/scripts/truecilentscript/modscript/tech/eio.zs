//
mods.enderio.SliceNSplice.removeRecipe(<enderio:item_capacitor_totemic>);
mods.enderio.SliceNSplice.removeRecipe(<enderio:block_enderman_skull:2>);
mods.enderio.SliceNSplice.removeRecipe(<enderio:item_material:40>);
mods.enderio.SliceNSplice.removeRecipe(<enderio:item_material:41>);
mods.enderio.SliceNSplice.removeRecipe(<enderio:item_material:43>);
mods.enderio.SliceNSplice.removeRecipe(<enderio:item_material:45>);
mods.enderio.SliceNSplice.removeRecipe(<enderio:item_material:56>);

mods.enderio.SliceNSplice.
addRecipe(<enderio:item_capacitor_totemic>,
[<contenttweaker:abyssal_ingot>,<minecraft:totem_of_undying>,<contenttweaker:abyssal_ingot>,<enderio:item_material:56>,<enderio:item_capacitor_crystalline>,<enderio:item_material:56>],
 1000,
 0
);

mods.enderio.SliceNSplice.
addRecipe(<enderio:block_enderman_skull:2>,
[<ore:ingotSoularium>,<enderio:block_enderman_skull>,<ore:ingotSoularium>,<nuclearcraft:water_source>,<enderio:item_basic_capacitor>,<nuclearcraft:water_source>],
 1000,
 0
);

mods.enderio.SliceNSplice.
addRecipe(<enderio:item_material:40>,
[<ore:ingotEnergeticAlloy>,<minecraft:skull:2>,<ore:ingotEnergeticAlloy>,<ore:itemSilicon>,<enderio:item_capacitor_silver>,<ore:itemSilicon>],
 1000,
 0
);

mods.enderio.SliceNSplice.
addRecipe(<enderio:item_material:41>,
[<ore:ingotSoularium>,<minecraft:skull:2>,<ore:ingotSoularium>,<ore:itemSilicon>,<mekanism:controlcircuit>,<ore:itemSilicon>],
 1000,
 0
);

mods.enderio.SliceNSplice.
addRecipe(<enderio:item_material:43>,
[<ore:ingotSoularium>,<enderio:block_enderman_skull>,<ore:ingotSoularium>,<ore:itemSilicon>,<enderio:item_alloy_ingot:2>,<ore:itemSilicon>],
 1000,
 0
);

mods.enderio.SliceNSplice.
addRecipe(<enderio:item_material:45>,
[<ore:ingotSoularium>,<minecraft:skull>,<ore:ingotSoularium>,<harvestcraft:zombiejerkyitem>,<enderio:item_capacitor_grainy>,<harvestcraft:zombiejerkyitem>],
 1000,
 0
);

//
mods.enderio.AlloySmelter.removeRecipe(<enderio:item_alloy_endergy_ingot:3>);
mods.enderio.AlloySmelter.removeRecipe(<enderio:item_alloy_endergy_ingot:2>);
mods.enderio.AlloySmelter.removeRecipe(<enderio:item_alloy_endergy_ingot:6>);
mods.enderio.AlloySmelter.removeRecipe(<enderio:item_alloy_endergy_ingot:1>);
mods.enderio.AlloySmelter.removeRecipe(<enderio:item_alloy_endergy_ingot:4>);
mods.enderio.AlloySmelter.removeRecipe(<enderio:item_alloy_endergy_ingot:5>);
mods.enderio.AlloySmelter.removeRecipe(<enderio:item_alloy_endergy_ingot>);

//
mods.nuclearcraft.alloy_furnace.removeRecipeWithOutput([<enderio:item_alloy_endergy_ingot:6>]);
mods.nuclearcraft.alloy_furnace.removeRecipeWithOutput([<enderio:item_alloy_endergy_ingot:1>]);
mods.nuclearcraft.alloy_furnace.removeRecipeWithOutput([<enderio:item_alloy_endergy_ingot>]);
mods.nuclearcraft.alloy_furnace.removeRecipeWithOutput([<enderio:item_alloy_endergy_ingot:5>]);
mods.nuclearcraft.alloy_furnace.removeRecipeWithOutput([<enderio:item_alloy_endergy_ingot:4>]);


mods.enderio.AlloySmelter.addRecipe(
<enderio:item_alloy_endergy_ingot:6>*1,
 [<enderio:item_alloy_endergy_ingot:5>*1,<minecraft:ender_eye>*2,<contenttweaker:stellarium_dust>*1],
 500,
 0.0
 );

mods.enderio.AlloySmelter.addRecipe(
<enderio:item_alloy_endergy_ingot:1>*1,
 [<enderio:item_alloy_endergy_ingot:6>*1,<enderio:item_material:36>*1,<ore:ingotPlatinum>*1],
 500,
 0.0
 );

mods.enderio.AlloySmelter.addRecipe(
<enderio:item_alloy_endergy_ingot>*1,
 [<ore:gravel>*1,<minecraft:clay_ball>*1,<ore:cobblestone>*1],
 500,
 0.0
 );

mods.enderio.AlloySmelter.addRecipe(
<enderio:item_alloy_endergy_ingot:5>*1,
 [<minecraft:redstone>*1,<ore:ingotSilver>*1,<minecraft:glowstone_dust>*1],
 500,
 0.0
 );

mods.enderio.AlloySmelter.addRecipe(
<enderio:item_alloy_endergy_ingot:4>*1,
 [<enderio:item_material:36>*1,<industrialforegoing:pink_slime_ingot>*1],
 500,
 0.0
 );

