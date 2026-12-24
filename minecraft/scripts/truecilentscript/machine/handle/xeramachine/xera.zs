import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;


//
RecipeBuilder.newBuilder("xera1", "starcreator",2500)
	.addEnergyPerTickInput(10240000)
        .addItemInput(<enderio:item_alloy_endergy_ingot:3>*8)
        .addItemInput(<moreplates:stellar_alloy_gear>*20)
        .addItemInput(<extraplanets:tier9_items:4>*10)
        .addItemInput(<avaritia:resource:4>*12)
        .addItemInput(<nuclearcraft:alloy:1>*1)
        .addItemInput(<extraplanets:wafer:3>*1)
	.addItemOutput(<enderio:item_stellar_alloy_helmet>*1)
	.build();


//
RecipeBuilder.newBuilder("xera2", "starcreator",2500)
	.addEnergyPerTickInput(10240000)
        .addItemInput(<enderio:item_alloy_endergy_ingot:3>*8)
        .addItemInput(<moreplates:stellar_alloy_gear>*20)
        .addItemInput(<extraplanets:tier9_items:4>*10)
        .addItemInput(<avaritia:resource:4>*12)
        .addItemInput(<nuclearcraft:alloy:1>*2)
        .addItemInput(<extraplanets:wafer:4>*1)
	.addItemOutput(<enderio:item_stellar_alloy_chestplate>*1)
	.build();


//
RecipeBuilder.newBuilder("xera3", "starcreator",2500)
	.addEnergyPerTickInput(10240000)
        .addItemInput(<enderio:item_alloy_endergy_ingot:3>*8)
        .addItemInput(<moreplates:stellar_alloy_gear>*20)
        .addItemInput(<extraplanets:tier9_items:4>*10)
        .addItemInput(<avaritia:resource:4>*12)
        .addItemInput(<nuclearcraft:alloy:1>*3)
        .addItemInput(<extraplanets:wafer:5>*1)
	.addItemOutput(<enderio:item_stellar_alloy_leggings>*1)
	.build();


//
RecipeBuilder.newBuilder("xera4", "starcreator",2500)
	.addEnergyPerTickInput(10240000)
        .addItemInput(<enderio:item_alloy_endergy_ingot:3>*8)
        .addItemInput(<moreplates:stellar_alloy_gear>*20)
        .addItemInput(<extraplanets:tier9_items:4>*10)
        .addItemInput(<avaritia:resource:4>*12)
        .addItemInput(<nuclearcraft:alloy:1>*4)
        .addItemInput(<extraplanets:wafer:2>*1)
	.addItemOutput(<enderio:item_stellar_alloy_boots>*1)
	.build();

//
RecipeBuilder.newBuilder("xera5", "xera",2000*16)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<contenttweaker:seraphinite>*64)
        .addItemInput(<draconicevolution:awakened_core>*8)
        .addItemInput(<draconicevolution:chaotic_core>*4)
        .addItemInput(<draconicadditions:chaos_stabilizer_core>*12)
	.addItemOutput(<contenttweaker:xeraphinite_core>*1)
	.build();


//
RecipeBuilder.newBuilder("Xera6", "xera",8000)
	.addEnergyPerTickInput(76000000)
        .addItemInput(<contenttweaker:seraphinite>*48)
        .addItemInput(<contenttweaker:ingot_xeraphinite>*12)
	.addItemInput(<stlpigmod:singularity_circuit_group>*4)
	.addItemInput(<stlpigmod:singularity_circuit>*4)
        .addItemOutput(<contenttweaker:xeracore_block>*1)
	.build();

//
RecipeBuilder.newBuilder("XeraInfinity1", "assemblyline",600)
	.addEnergyPerTickInput(1700000)
        .addItemInput(<avaritia:resource:5>*4)
        .addItemInput(<avaritia:resource:6>*10)
	.addItemInput(<contenttweaker:blend_module>*4)
	.addItemInput(<stlpigmod:living_circuit_group>*2)
	.addItemInput(<avaritia:singularity>*1)
	.addItemInput(<nuclearcraft:helm_hazmat>*1)
        .addItemOutput(<avaritia:infinity_helmet>*1)
	.build();

//
RecipeBuilder.newBuilder("XeraInfinity2", "assemblyline",600)
	.addEnergyPerTickInput(1700000)
        .addItemInput(<avaritia:resource:5>*4)
        .addItemInput(<avaritia:resource:6>*16)
	.addItemInput(<contenttweaker:blend_module>*4)
	.addItemInput(<stlpigmod:living_circuit_group>*2)
	.addItemInput(<avaritia:singularity:7>*1)
	.addItemInput(<nuclearcraft:chest_hazmat>*1)
        .addItemOutput(<stellarlightresurrection:infinity_armor>*1)
	.build();

//
RecipeBuilder.newBuilder("XeraInfinity3", "assemblyline",600)
	.addEnergyPerTickInput(1700000)
        .addItemInput(<avaritia:resource:5>*4)
        .addItemInput(<avaritia:resource:6>*14)
	.addItemInput(<contenttweaker:blend_module>*4)
	.addItemInput(<stlpigmod:living_circuit_group>*2)
	.addItemInput(<avaritia:singularity:5>*1)
	.addItemInput(<nuclearcraft:legs_hazmat>*1)
        .addItemOutput(<avaritia:infinity_pants>*1)
	.build();

//
RecipeBuilder.newBuilder("XeraInfinity4", "assemblyline",600)
	.addEnergyPerTickInput(1700000)
        .addItemInput(<avaritia:resource:5>*4)
        .addItemInput(<avaritia:resource:6>*8)
	.addItemInput(<contenttweaker:blend_module>*4)
	.addItemInput(<stlpigmod:living_circuit_group>*2)
	.addItemInput(<avaritia:singularity:6>*1)
	.addItemInput(<nuclearcraft:boots_hazmat>*1)
        .addItemOutput(<avaritia:infinity_boots>*1)
	.build();