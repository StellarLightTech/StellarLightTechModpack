import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;



//
RecipeBuilder.newBuilder("xerachaos", "xera",250)
	.addEnergyPerTickInput(20080000)
        .addItemInput(<draconicadditions:chaos_heart>*4)
        .addItemInput(<draconicevolution:chaotic_core>*8)
        .addItemInput(<draconicevolution:chaos_shard>*32)
        .addItemInput(<avaritia:block_resource>*64)
	.addItemOutput(<draconicadditions:chaotic_energy_core>*1)
	.build();

//
RecipeBuilder.newBuilder("xeradragonic1", "xera",1000)
	.addEnergyPerTickInput(8192000)
        .addItemInput(<draconicevolution:draconic_ingot>*32)
        .addItemInput(<draconicevolution:wyvern_core>*14)
        .addItemInput(<draconicevolution:wyvern_energy_core>*8)
        .addItemInput(<draconicevolution:energy_crystal:7>*2)
        .addItemInput(<draconicevolution:awakened_core>*1)
        .addItemInput(<draconicevolution:draconic_energy_core>*2)
        .addItemInput(<extraplanets:tier5_items:3>*64)
        .addItemInput(<extraplanets:zinc_helmet>*1)
	.addItemOutput(<draconicevolution:draconic_helm>*1)
	.build();

//
RecipeBuilder.newBuilder("xeradragonic2", "xera",1000)
	.addEnergyPerTickInput(8192000)
        .addItemInput(<draconicevolution:draconic_ingot>*32)
        .addItemInput(<draconicevolution:wyvern_core>*14)
        .addItemInput(<draconicevolution:wyvern_energy_core>*8)
        .addItemInput(<draconicevolution:energy_crystal:7>*2)
        .addItemInput(<draconicevolution:awakened_core>*3)
        .addItemInput(<draconicevolution:draconic_energy_core>*2)
        .addItemInput(<extraplanets:tier5_items:3>*64)
        .addItemInput(<extraplanets:zinc_chest>*1)
	.addItemOutput(<draconicevolution:draconic_chest>*1)
	.build();

//
RecipeBuilder.newBuilder("xeradragonic3", "xera",1000)
	.addEnergyPerTickInput(8192000)
        .addItemInput(<draconicevolution:draconic_ingot>*32)
        .addItemInput(<draconicevolution:wyvern_core>*14)
        .addItemInput(<draconicevolution:wyvern_energy_core>*8)
        .addItemInput(<draconicevolution:energy_crystal:7>*2)
        .addItemInput(<draconicevolution:awakened_core>*3)
        .addItemInput(<draconicevolution:draconic_energy_core>*2)
        .addItemInput(<extraplanets:tier5_items:3>*64)
        .addItemInput(<extraplanets:zinc_legings>*1)
	.addItemOutput(<draconicevolution:draconic_legs>*1)
	.build();


//
RecipeBuilder.newBuilder("xeradragonic4", "xera",1000)
	.addEnergyPerTickInput(8192000)
        .addItemInput(<draconicevolution:draconic_ingot>*32)
        .addItemInput(<draconicevolution:wyvern_core>*14)
        .addItemInput(<draconicevolution:wyvern_energy_core>*8)
        .addItemInput(<draconicevolution:energy_crystal:7>*2)
        .addItemInput(<draconicevolution:awakened_core>*3)
        .addItemInput(<draconicevolution:draconic_energy_core>*2)
        .addItemInput(<extraplanets:tier5_items:3>*64)
        .addItemInput(<extraplanets:zinc_boots>*1)
	.addItemOutput(<draconicevolution:draconic_boots>*1)
	.build();

//
RecipeBuilder.newBuilder("xeraingot", "xera",50)
	.addEnergyPerTickInput(21600000)
        .addItemInput(<contenttweaker:xeraphinite_core>*1)
        .addItemInput(<contenttweaker:earth_metal>*20)
        .addItemInput(<avaritia:resource:1>*1)
        .addFluidInput(<liquid:cl2_pure>*200000)
        .addFluidOutput(
<liquid:clean_water_fluid>*2000)
	.addItemOutput(<contenttweaker:ingot_xeraphinite>*1)
	.build();