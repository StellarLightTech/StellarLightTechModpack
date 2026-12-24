#priority 50
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;

import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;
import mods.modularmachinery.FactoryRecipeTickEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.SmartInterfaceUpdateEvent;

import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;

import mods.modularmachinery.IMachineController;
import mods.modularmachinery.SmartInterfaceData;
import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.SmartInterfaceType;
import mods.modularmachinery.FactoryRecipeThread;

import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;

MachineModifier.setMaxThreads("starorefactory", 0);

//
MMEvents.onControllerGUIRender("starorefactory", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    var info as string[] = [
        "§b<♦><♦><♦> 矿物处理 <♦><♦><♦>",
        "§f此工厂具有8条并行线程",	
    ];

    event.extraInfo = info;
});

//
function registerForgeRecipe(threadId as string) {
    // 直接使用传入的字符串作为线程标识，无任何限制/转换
    val threadDisplayName = "处理线程 #" + threadId;
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("starorefactory", HotNumThread);

//
RecipeBuilder.newBuilder("starorefactory0_" + threadId, "starorefactory",2)
        .addItemInput(<mekanism:clump>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<minecraft:iron_ingot>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactory1_" + threadId, "starorefactory",2)
        .addItemInput(<mekanism:clump:1>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<minecraft:gold_ingot>
*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactory2_" + threadId, "starorefactory",2)
        .addItemInput(<mekanism:clump:2>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<mekanism:ingot:1>
*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactory3_" + threadId, "starorefactory",2)
        .addItemInput(<mekanism:clump:3>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<thermalfoundation:material:128>
*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactory4_" + threadId, "starorefactory",2)
        .addItemInput(<mekores:mekanismore:12>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<thermalfoundation:material:133>*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactory5_" + threadId, "starorefactory",2)
        .addItemInput(<mekores:mekanismore:2>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<nuclearcraft:ingot:4>
*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactory6_" + threadId, "starorefactory",2)
        .addItemInput(<mekanism:clump:6>*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<thermalfoundation:material:131>
*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactory7_" + threadId, "starorefactory",2)
        .addItemInput(<mekanism:clump:5>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<thermalfoundation:material:130>
*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactory8_" + threadId, "starorefactory",2)
        .addItemInput(<mekanism:clump:4>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<thermalfoundation:material:129>
*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactory9_" + threadId, "starorefactory",2)
        .addItemInput(<mekores:mekanismore:17>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<thermalfoundation:material:134>
*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactory10_" + threadId, "starorefactory",2)
        .addItemInput(<mekores:mekanismore:50>
*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<draconicevolution:draconium_ingot>
*60)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactory11_" + threadId, "starorefactory",2)
        .addItemInput(<mekores:mekanismore:47>
*6)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<astralsorcery:itemcraftingcomponent:1>
*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactory12_" + threadId, "starorefactory",2)
        .addItemInput(<mekores:mekanismore:46>*4)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<astralsorcery:itemcraftingcomponent:1>*10)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactory13_" + threadId, "starorefactory",2)
        .addItemInput(<mekores:mekanismore:45>*5)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<astralsorcery:itemcraftingcomponent:1>
*15)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactory14_" + threadId, "starorefactory",2)
        .addItemInput(<extraplanets:uranus:3>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<extraplanets:tier7_items:5>
*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactory15_" + threadId, "starorefactory",2)
        .addItemInput(<aoa3:sapphire_ore>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<aoa3:sapphire>
*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactory16_" + threadId, "starorefactory",2)
        .addItemInput(<aoa3:jade_ore>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<aoa3:jade>
*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactory17_" + threadId, "starorefactory",2)
        .addItemInput(<aoa3:amethyst_ore>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<aoa3:amethyst>
*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactory18_" + threadId, "starorefactory",2)
        .addItemInput(<stellarlightresurrection:bastnasite_ore>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<stellarlightresurrection:bastnasite>
*4)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("starorefactoryx_" + threadId, "starorefactory",2)
        .addItemInput(<extraplanets:tier4_items:5>*2)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*800)
        .addItemOutput(<stlpigmod:glassy_carbon_rod>
*1)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactoryy_" + threadId, "starorefactory",10)
        .addItemInput(<stlpigmod:synthetic_crude_glassy_carbon>*2)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*1200)
        .addItemOutput(<stlpigmod:glassy_carbon_rod>
*1)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactorygem0_" + threadId, "starorefactory",2)
        .addItemInput(<ore:raworeEmerald>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<minecraft:emerald>
*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactorygem1_" + threadId, "starorefactory",2)
        .addItemInput(<ore:oreDiamond>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<minecraft:diamond>
*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactorygem2_" + threadId, "starorefactory",2)
        .addItemInput(<ore:oreAquamarine>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<astralsorcery:itemcraftingcomponent>
*8)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactorygem3_" + threadId, "starorefactory",2)
        .addItemInput(<ore:oreLapis>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<minecraft:dye:4>
*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactorygem4_" + threadId, "starorefactory",2)
        .addItemInput(<ore:oreRedstone>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<minecraft:redstone>
*6)
	.setThreadName(threadDisplayName)
	.build();
	
	
//
RecipeBuilder.newBuilder("starorefactorynether1_" + threadId, "starorefactory",2)
        .addItemInput(<stlpigmod:zinc_ore>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<stlpigmod:zinc_ingot>
*4)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("starorefactorynether2_" + threadId, "starorefactory",2)
        .addItemInput(<stlpigmod:tungsten_ore>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<stlpigmod:tungsten_ingot>
*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("starorefactoryvenus1_" + threadId, "starorefactory",2)
        .addItemInput(<galacticraftplanets:venus:13>*1)
	.addFluidInput(
<liquid:astralsorcery.liquidstarlight>
*600)
        .addItemOutput(<galacticraftplanets:basic_item_venus:4>
*12)
	.setThreadName(threadDisplayName)
	.build();
}

// ===================== 熔炼线程数 ====================
// 从0开始写写到n,总数为n+1
// ===================== 熔炼线程数 ====================
// 批量注册 熔炼线程 #0 ~ 熔炼线程 #7 （共8个线程，直接复制使用）
registerForgeRecipe("0");
registerForgeRecipe("1");
registerForgeRecipe("2");
registerForgeRecipe("3");
registerForgeRecipe("4");
registerForgeRecipe("5");
registerForgeRecipe("6");
registerForgeRecipe("7");