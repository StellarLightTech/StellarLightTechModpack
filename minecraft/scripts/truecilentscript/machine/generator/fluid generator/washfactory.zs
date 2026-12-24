#priority 5500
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

//
MachineModifier.setMaxThreads("washfactory",0);

//
val UUInputThreadName = "蒸汽加压仓";
val UUInputThread = FactoryRecipeThread.createCoreThread(UUInputThreadName);
MachineModifier.addCoreThread("washfactory", UUInputThread);

//
MMEvents.onControllerGUIRender("washfactory", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
    var info as string[] = [
        "§7<♦><♦><♦> 高压洗气工厂 <♦><♦><♦>",
        "§f输入高压蒸汽进入工厂胶水仓",
        "§f使用高压蒸汽快速驱动洗气",
        "§f此工厂具有20条并行线程",	
        "§9高压蒸汽最大容量：§b5000000.0",
        "§9压力大小：§b" + remainUU + "§9/5000000.0",
    ];

    event.extraInfo = info;
});


//
RecipeBuilder.newBuilder("washfactoryuuinput1", "washfactory",2)
    .addFluidInput(<liquid:high_pressure_steam>*10000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU >= 5000000.0f) {
            event.setFailed("工厂内压力仓已经满了！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.min(remainUU + 10000.0f, 5000000.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("加压中...");
    })
    .addRecipeTooltip("蒸汽加压仓运行。")
    .addRecipeTooltip("输入高压蒸汽提高10000点压力。")
    .setThreadName("蒸汽加压仓")
    .build();
		
		
//
function registerForgeRecipe(threadId as string) {
    // 直接使用传入的字符串作为线程标识，无任何限制/转换
    val threadDisplayName = "洗气线程 #" + threadId; 
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("washfactory", HotNumThread); 

//
RecipeBuilder.newBuilder("washfactory_1_" + threadId, "washfactory",2)
    .addEnergyPerTickInput(200000) 
    .addFluidInput(<liquid:liquidchlorine>*1000)
    .addFluidInput(<liquid:brine>*40000)
    .addFluidOutput(<liquid:cl2_pure>*1000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
	
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        if (remainUU < 100.0f) {
            event.setFailed("压力不足，需要至少100点！");
			return;
        }
		
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

	    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        
        val newHeat = Math.max(remainUU - 100.0f, 0.0f);
		
        map["UUAmount"] = newHeat;
        ctrl.customData = data;
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("洗气中...");
    })
    .addRecipeTooltip("洗气线程运行。")
    .addRecipeTooltip("降低工厂内100点压力。")
    .setThreadName(threadDisplayName) 
    .build();
}

// ===================== 熔炼线程数 ====================
// 从0开始写写到n,总数为n+1
// ===================== 熔炼线程数 ====================
// 批量注册 熔炼线程 #0 ~ 熔炼线程 #19 （共20个线程，直接复制使用）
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
registerForgeRecipe("10");
registerForgeRecipe("11");
registerForgeRecipe("12");
registerForgeRecipe("13");
registerForgeRecipe("14");
registerForgeRecipe("15");
registerForgeRecipe("16");
registerForgeRecipe("17");
registerForgeRecipe("18");
registerForgeRecipe("19");
