import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("singularitydecode0", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity>)
	.addItemOutput(<minecraft:iron_block>*2400)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode1", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:1>)
	.addItemOutput(<minecraft:gold_block>*1200)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode2", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:2>)
	.addItemOutput(<minecraft:lapis_block>*1200)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode3", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:3>)
	.addItemOutput(<minecraft:redstone_block>*3000)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode4", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:4>)
	.addItemOutput(<minecraft:quartz_block>*1200)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode5", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:5>)
	.addItemOutput(<ic2:resource:6>*2400)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode6", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:6>)
	.addItemOutput(<ic2:resource:9>*2400)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode7", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:7>)
	.addItemOutput(<ic2:resource:7>*1800)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode8", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:8>)
	.addItemOutput(<ic2:resource:15>*1800)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode9", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:9>)
	.addItemOutput(<thermalfoundation:storage:5>*2400)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode10", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:10>)
	.addItemOutput(<minecraft:diamond_block>*1800)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode11", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:11>)
	.addItemOutput(<minecraft:emerald_block>*1200)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode13", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:13>)
	.addItemOutput(<thermalfoundation:storage:6>*900)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode14", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<avaritia:singularity:14>)
	.addItemOutput(<thermalfoundation:storage:7>*600)
	.build();

//
RecipeBuilder.newBuilder("singularitydecode15", "singularitydecode",100)
        .addEnergyPerTickInput(360000000)
        .addItemInput(<stlpigmod:aluminium_singularity>)
	.addItemOutput(<thermalfoundation:storage:4>*1440)
	.build();
