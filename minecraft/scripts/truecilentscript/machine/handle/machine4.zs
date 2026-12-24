import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("starcreator1", "starcreator",60)
	.addEnergyPerTickInput(1500000000)
        .addItemInput(<nuclearcraft:fusion_core>*1)
        .addItemInput(<avaritia:singularity:3>*1)
        .addItemInput(<stlpigmod:timing_circuit>*1)
        .addItemInput(<modularmachinery:blockenergyoutputhatch:7>*64)
        .addItemInput(<moreplates:melodic_alloy_plate>*64)
        .addItemInput(<mekanism:teleportationcore>*64)
        .addItemInput(<contenttweaker:super_solar_core>*1)
	.addItemOutput(<stellarlight:sun_red>*1)
	.build();

//
RecipeBuilder.newBuilder("starcreator2", "starcreator",60)
	.addEnergyPerTickInput(1500000000)
        .addItemInput(<nuclearcraft:fusion_core>*2)
        .addItemInput(<avaritia:singularity:1>*1)
        .addItemInput(<stlpigmod:timing_circuit>*2)
        .addItemInput(<modularmachinery:blockenergyoutputhatch:7>*64)
        .addItemInput(<moreplates:melodic_alloy_plate>*64)
        .addItemInput(<mekanism:teleportationcore>*64)
        .addItemInput(<contenttweaker:super_solar_core>*4)
	.addItemOutput(<stellarlight:sun_yellow>*1)
	.build();

//
RecipeBuilder.newBuilder("starcreator3", "starcreator",60)
	.addEnergyPerTickInput(1500000000)
        .addItemInput(<nuclearcraft:fusion_core>*6)
        .addItemInput(<avaritia:singularity:4>*1)
        .addItemInput(<stlpigmod:timing_circuit>*4)
        .addItemInput(<modularmachinery:blockenergyoutputhatch:7>*64)
        .addItemInput(<moreplates:melodic_alloy_plate>*64)
        .addItemInput(<mekanism:teleportationcore>*64)
        .addItemInput(<contenttweaker:super_solar_core>*16)
	.addItemOutput(<stellarlight:sun_white>*1)
	.build();

//
RecipeBuilder.newBuilder("starcreator4", "starcreator",60)
	.addEnergyPerTickInput(1500000000)
        .addItemInput(<nuclearcraft:fusion_core>*24)
        .addItemInput(<avaritia:singularity:10>*1)
        .addItemInput(<stlpigmod:timing_circuit>*6)
        .addItemInput(<modularmachinery:blockenergyoutputhatch:7>*64)
        .addItemInput(<moreplates:melodic_alloy_plate>*64)
        .addItemInput(<mekanism:teleportationcore>*64)
        .addItemInput(<contenttweaker:super_solar_core>*64)
	.addItemOutput(<stellarlight:sun_blue>*1)
	.build();

//
RecipeBuilder.newBuilder("starcreator5", "starcreator",60)
	.addEnergyPerTickInput(1500000000)
        .addItemInput(<nuclearcraft:fusion_core>*40)
        .addItemInput(<avaritia:singularity:2>*1)
        .addItemInput(<stlpigmod:timing_circuit>*8)
        .addItemInput(<modularmachinery:blockenergyoutputhatch:7>*64)
        .addItemInput(<moreplates:melodic_alloy_plate>*64)
        .addItemInput(<mekanism:teleportationcore>*64)
        .addItemInput(<contenttweaker:super_solar_core>*64)
	.addItemOutput(<stellarlight:sun_purple>*1)
	.build();