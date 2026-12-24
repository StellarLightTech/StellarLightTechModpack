#priority 550
#loader crafttweaker reloadable

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.data.IData;

//
RecipeBuilder.newBuilder("precisiongemlenscarver1", "precisiongemlenscarver",100)
	.addEnergyPerTickInput(25000000)
        .addFluidInput(<liquid:grinding_fluid>*50000)
        .addFluidInput(<liquid:matter_plasma>*10000)
        .addFluidOutput(<liquid:sewage>*25000)
        .addFluidOutput(<liquid:exhaust_steam>*25000)
        .addItemInput(<contenttweaker:beryl_wafer>*64)
        .addItemInput(<contenttweaker:amethyst_wafer>*64)
        .addItemInput(<contenttweaker:sapphire_wafer>*64)
        .addItemInput(<contenttweaker:jade_wafer>*64)
        .addItemInput(<extraplanets:wafer:1>*64)
        .addItemInput(<extraplanets:wafer:2>*64)
        .addItemInput(<extraplanets:wafer>*64)
	.addItemOutput(<stellarlightresurrection:multi_gem_composite_lens>*1)
	.build();
	
//
RecipeBuilder.newBuilder("precisiongemlenscarver2", "precisiongemlenscarver",100)
	.addEnergyPerTickInput(25000000)
        .addFluidInput(<liquid:grinding_fluid>*50000)
        .addFluidInput(<liquid:matter_plasma>*10000)
        .addFluidOutput(<liquid:sewage>*25000)
        .addFluidOutput(<liquid:exhaust_steam>*25000)
        .addItemInput(<industrialforegoing:laser_lens:6>*1)
        .addItemInput(<aoa3:rosite_block>*64)
        .addItemInput(<aoa3:rosite_block>*64)
        .addItemInput(<aoa3:rosite_block>*64)
	.addItemOutput(<stellarlightresurrection:rosite_lens>*1)
	.build();
	
//
RecipeBuilder.newBuilder("precisiongemlenscarver3", "precisiongemlenscarver",100)
	.addEnergyPerTickInput(25000000)
        .addFluidInput(<liquid:grinding_fluid>*50000)
        .addFluidInput(<liquid:matter_plasma>*10000)
        .addFluidOutput(<liquid:sewage>*25000)
        .addFluidOutput(<liquid:exhaust_steam>*25000)
        .addItemInput(<industrialforegoing:laser_lens:4>*1)
        .addItemInput(<thaumcraft:amber_block>*64)
        .addItemInput(<thaumcraft:amber_block>*64)
        .addItemInput(<thaumcraft:amber_block>*64)
	.addItemOutput(<stellarlightresurrection:amber_lens>*1)
	.build();
	
//
RecipeBuilder.newBuilder("precisiongemlenscarver4", "precisiongemlenscarver",100)
	.addEnergyPerTickInput(25000000)
        .addFluidInput(<liquid:grinding_fluid>*50000)
        .addFluidInput(<liquid:matter_plasma>*10000)
        .addFluidOutput(<liquid:sewage>*25000)
        .addFluidOutput(<liquid:exhaust_steam>*25000)
        .addItemInput(<industrialforegoing:laser_lens:13>*1)
        .addItemInput(<aoa3:jade_block>*64)
        .addItemInput(<aoa3:jade_block>*64)
        .addItemInput(<aoa3:jade_block>*64)
	.addItemOutput(<stellarlightresurrection:jade_lens>*1)
	.build();
	
//
RecipeBuilder.newBuilder("precisiongemlenscarver5", "precisiongemlenscarver",100)
	.addEnergyPerTickInput(25000000)
        .addFluidInput(<liquid:grinding_fluid>*50000)
        .addFluidInput(<liquid:matter_plasma>*10000)
        .addFluidOutput(<liquid:sewage>*25000)
        .addFluidOutput(<liquid:exhaust_steam>*25000)
        .addItemInput(<industrialforegoing:laser_lens:10>*1)
        .addItemInput(<aoa3:amethyst_block>*64)
        .addItemInput(<aoa3:amethyst_block>*64)
        .addItemInput(<aoa3:amethyst_block>*64)
	.addItemOutput(<stellarlightresurrection:amethyst_lens>*1)
	.build();

//
RecipeBuilder.newBuilder("precisiongemlenscarver6", "precisiongemlenscarver",100)
	.addEnergyPerTickInput(25000000)
        .addFluidInput(<liquid:grinding_fluid>*50000)
        .addFluidInput(<liquid:matter_plasma>*10000)
        .addFluidOutput(<liquid:sewage>*25000)
        .addFluidOutput(<liquid:exhaust_steam>*25000)
        .addItemInput(<industrialforegoing:laser_lens:11>*1)
        .addItemInput(<aoa3:sapphire_block>*64)
        .addItemInput(<aoa3:sapphire_block>*64)
        .addItemInput(<aoa3:sapphire_block>*64)
	.addItemOutput(<stellarlightresurrection:sapphire_lens>*1)
	.build();


