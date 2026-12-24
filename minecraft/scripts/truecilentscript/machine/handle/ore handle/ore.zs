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

MachineModifier.setMaxThreads("betterorefactory", 0);

//
MMEvents.onControllerGUIRender("betterorefactory", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    var info as string[] = [
        "§b<♦><♦><♦> 矿物处理 <♦><♦><♦>",
        "§f此工厂具有10条并行线程",	
    ];

    event.extraInfo = info;
});

//
function registerForgeRecipe(threadId as string) {
    // 直接使用传入的字符串作为线程标识，无任何限制/转换
    val threadDisplayName = "处理线程 #" + threadId;
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("betterorefactory", HotNumThread);

//
RecipeBuilder.newBuilder("betterorefactoryextra_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<contenttweaker:washed_ore_platinum>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:11>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory0_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreNickel>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:10>*6)
	.setThreadName(threadDisplayName)
	.build();


//
RecipeBuilder.newBuilder("betterorefactory1_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:orePlatinum>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:11>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory2_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreAluminum>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:12>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory3_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreCopper>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory4_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreTin>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:1>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory5_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreSilver>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:2>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory6_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreLead>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:3>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory7_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreIron>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:5>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory8_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreGold>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:6>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory9_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreOsmium>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:7>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory10_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreUranium>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:8>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory11_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<bigreactors:oreyellorite>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:9>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory12_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreBoron>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:13>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory13_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreLithium>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:14>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory14_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreMagnesium>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:15>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory15_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<ore:oreThorium>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:16>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory16_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<galacticraftplanets:mars:2>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:17>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory17_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<extraplanets:mercury:10>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:18>*6)
	.setThreadName(threadDisplayName)
	.build();

	
//
RecipeBuilder.newBuilder("betterorefactory18_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<extraplanets:eris:6>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:19>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory19_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<extraplanets:pluto:6>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:20>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory20_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<extraplanets:neptune:6>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:21>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory21_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<extraplanets:mercury:6>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:22>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactory22_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<extraplanets:jupiter:6>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:23>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory23_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<aoa3:rosite_ore>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:30>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory24_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<aoa3:limonite_ore>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:31>*6)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactory25_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(153600)
        .addItemInput(<aoa3:emberstone_ore>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:32>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryeight0_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<mets:niobium_crushed>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mets:niobium_dust>*7)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryeight1_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<mets:titanium_crushed>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mets:titanium_dust>*7)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryfive0_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<galacticraftcore:ic2compat:2>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekores:mekanismore:33>*7)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactoryfive1_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<ic2:crushed>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekanism:dirtydust:3>*7)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryfive2_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<ic2:crushed:1>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekanism:dirtydust:1>*7)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryfive3_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<ic2:crushed:2>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekanism:dirtydust>*7)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryfive4_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<ic2:crushed:3>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekanism:dirtydust:6>*7)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryfive5_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<ic2:crushed:4>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekanism:dirtydust:5>*7)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryfive6_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<ic2:crushed:5>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekanism:dirtydust:4>*7)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryfive7_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<ic2:crushed:6>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekores:mekanismore:3>*7)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactoryfive8_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<aoa3:crushed_limonite_ore>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekores:mekanismore:343>*7)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactoryfive9_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<aoa3:crushed_rosite_ore>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekores:mekanismore:358>*7)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactoryfive10_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(204800)
        .addItemInput(<aoa3:crushed_emberstone_ore>*2)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<mekores:mekanismore:328>*7)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryextra0_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<galacticraftcore:ic2compat:1>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:12>*4)
	.setThreadName(threadDisplayName)
	.build();
	
RecipeBuilder.newBuilder("betterorefactoryextra1_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<ic2:purified>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part>*4)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryextra2_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<ic2:purified:1>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:6>*4)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryextra3_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<ic2:purified:2>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:5>*4)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryextra4_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<ic2:purified:3>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:3>*4)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryextra5_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<ic2:purified:4>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:2>*4)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryextra6_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<ic2:purified:5>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:1>*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactoryextra7_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<ic2:purified:6>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:8>*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactoryextra8_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<aoa3:purified_crushed_rosite_ore>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:30>*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactoryextra9_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<aoa3:purified_crushed_limonite_ore>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:31>*4)
	.setThreadName(threadDisplayName)
	.build();

//
RecipeBuilder.newBuilder("betterorefactoryextra10_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<aoa3:purified_crushed_emberstone_ore>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<contenttweaker:material_part:32>*4)
	.setThreadName(threadDisplayName)
	.build();
	
	
//
RecipeBuilder.newBuilder("betterorefactoryplanet0_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<extraplanets:ceres:6>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<extraplanets:ingot_uranium>*8)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryplanet1_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<extraplanets:saturn:6>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<extraplanets:tier6_items:5>*8)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactoryplanet2_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<galacticraftplanets:item_basic_asteroids:4>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<galacticraftplanets:item_basic_asteroids>*3)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactorynew0_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<stlpigmod:tungsten_ore>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<stlpigmod:tungsten_ingot>*6)
	.setThreadName(threadDisplayName)
	.build();
	
//
RecipeBuilder.newBuilder("betterorefactorynew1_" + threadId, "betterorefactory",3)
        .addEnergyPerTickInput(102400)
        .addItemInput(<stlpigmod:zinc_ore>)
        .addFluidInput(<liquid:hydrofluoric_acid>*150)
	.addItemOutput(<stlpigmod:zinc_ingot>*6)
	.setThreadName(threadDisplayName)
	.build();
}

// ===================== 熔炼线程数 ====================
// 从0开始写写到n,总数为n+1
// ===================== 熔炼线程数 ====================
// 批量注册 熔炼线程 #0 ~ 熔炼线程 #9 （共10个线程，直接复制使用）
registerForgeRecipe("0");
registerForgeRecipe("1");
registerForgeRecipe("2");
registerForgeRecipe("3");
registerForgeRecipe("4");
registerForgeRecipe("5");
registerForgeRecipe("6");
registerForgeRecipe("7");
registerForgeRecipe("8");
registerForgeRecipe("9");