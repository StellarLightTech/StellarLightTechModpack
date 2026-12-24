import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("singularitymaker1", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<environmentaltech:aethium_crystal>*3600)
	.addItemOutput(<contenttweaker:tier_six_singularity>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker2", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<environmentaltech:pladium_crystal>*1600)
	.addItemOutput(<contenttweaker:tier_four_singularity>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker3", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<thaumcraft:crystal_aer>*150)
        .addItemInput(<thaumcraft:crystal_ignis>*150)
        .addItemInput(<thaumcraft:crystal_aqua>*150)
        .addItemInput(<thaumcraft:crystal_terra>*150)
        .addItemInput(<thaumcraft:crystal_ordo>*150)
        .addItemInput(<thaumcraft:crystal_perditio>*150)
	.addItemOutput(<stlpigmod:dark_crystal>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker4", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<stlpigmod:dark_crystal>*420)
	.addItemOutput(<contenttweaker:dark_singularity>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker6", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<minecraft:stone>*720)
	.addItemOutput(<contenttweaker:super_stone>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker7", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<contenttweaker:super_stone>*420)
	.addItemOutput(<contenttweaker:small_singularity>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker8", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<contenttweaker:electron>*720)
        .addItemInput(<contenttweaker:positron>*720)
	.addItemOutput(<stlpigmod:condensed_singularity>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker9", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<stlpigmod:palladium_alloy_glass_fragment>*30)
	.addItemOutput(<stlpigmod:palladium_alloy_glass>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker10", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<contenttweaker:neutron>*1020)
	.addItemOutput(<contenttweaker:compressed_neutron_ingot>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker11", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<contenttweaker:compressed_neutron_ingot>*3)
	.addItemOutput(<stlpigmod:neutron_plate>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker12", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<stlpigmod:aluminum_honeycomb>*6)
	.addItemOutput(<stlpigmod:aluminum_honeycomb_ingot>*1)
	.build();

//
RecipeBuilder.newBuilder("singularitymaker13", "singularitymaker",5)
	.addEnergyPerTickInput(1024000)
        .addItemInput(<extraadventure:siriusb_glowstone>*12)
	.addItemOutput(<extraadventure:compressed_siriusb_glowstone_ingot>*1)
	.build();


