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
MachineModifier.setMaxThreads("particlefusion",0);

//
val NanoCraftingThreadName = "纳米金属聚合产线";
val NanoCraftingThread = FactoryRecipeThread.createCoreThread(NanoCraftingThreadName);
MachineModifier.addCoreThread("particlefusion", NanoCraftingThread);

//
val NeutronCraftingThreadName = "简并中子聚合产线";
val NeutronCraftingThread = FactoryRecipeThread.createCoreThread(NeutronCraftingThreadName);
MachineModifier.addCoreThread("particlefusion", NeutronCraftingThread);

//
val UUInputThreadName = "UU物质输入总线";
val UUInputThread = FactoryRecipeThread.createCoreThread(UUInputThreadName);
MachineModifier.addCoreThread("particlefusion", UUInputThread);

//
MMEvents.onControllerGUIRender("particlefusion", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
    var info as string[] = [
        "§d<♦><♦><♦> 微粒聚合器 <♦><♦><♦>",
        "§f输入UU物质改变胶体场",
        "§f胶体场密度到一定数值才可合成",
        "§f合成会降低一定的胶体场密度",
        "§9胶体场密度：§b" + remainUU + "§9/5000000.0",
    ];

    if (remainUU < 35000.0f) {
        info += "§e 当前胶体场密度过低。";
    }

    event.extraInfo = info;
});

//
RecipeBuilder.newBuilder("particlefusion1", "particlefusion",2)
	.addEnergyPerTickInput(150000)
	.addItemInput(<contenttweaker:titanium_platinum_vanadium_alloy_ingot>*5)
	.addItemOutput(<mets:nano_living_metal>*20)

    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();

        if (remainUU < 10000.0f) {
            event.setFailed("胶体场密度不足！"); 
            return;
        }
    })

    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        val newUU = Math.max(remainUU - 200.0f, 0.0f);
        
        map["UUAmount"] = newUU;
        ctrl.customData = data; 
    })
    .addRecipeTooltip("纳米金属聚合产线运行。")
    .addRecipeTooltip("胶体场密度大于10000才可运作。")
    .addRecipeTooltip("每次合成降低200胶体场密度。")
    .setThreadName(NanoCraftingThreadName)
    .build();
		
//
RecipeBuilder.newBuilder("particlefusion2", "particlefusion",2)
	.addEnergyPerTickInput(150000)
	.addItemInput(<moreplates:neutronium_plate>*10)
	.addItemOutput(<mets:neutron_plate>*10)

    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();

        if (remainUU < 50000.0f) {
            event.setFailed("胶体场密度不足！"); 
            return;
        }
    })

    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        val newUU = Math.max(remainUU - 1000.0f, 0.0f);
        
        map["UUAmount"] = newUU;
        ctrl.customData = data; 
    })
    .addRecipeTooltip("简并中子聚合产线运行。")
    .addRecipeTooltip("胶体场密度大于500000才可运作。")
    .addRecipeTooltip("每次合成降低1000胶体场密度。")
    .setThreadName(NeutronCraftingThreadName)
    .build();

//
RecipeBuilder.newBuilder("particlefusionuuinput1", "particlefusion",10)
    .addFluidInput(<liquid:ic2uu_matter>*100)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        if (checkMaxUU(event.controller.customData.asMap())) {
            event.setFailed("胶体场密度已到最大值！");
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val thread = event.factoryRecipeThread;
        
        thread.setStatusInfo("添加UU物质完成！");
        
        if (!checkMaxUU(ctrl.customData.asMap())) {
            addUU(ctrl, 1000.0f);
        }
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("添加UU物质中...");
        
        if (checkMaxUU(event.controller.customData.asMap())) {
            event.factoryRecipeThread.activeRecipe.tick = event.factoryRecipeThread.activeRecipe.totalTick;
        }
    })
    .addRecipeTooltip("UU物质输入总线运行。")
    .addRecipeTooltip("增加的密度 = 1000×[ln(最大容量-当前密度+1)/ln (最大容量+1)]。")
    .setThreadName(UUInputThreadName)
    .build();
		
		

//
function checkMaxUU(map as IData[string]) as bool {
    val remainUU = isNull(map["UUAmount"]) ? 0 : map["UUAmount"].asFloat();
    return remainUU >= 5000000;
}


// 
function addUU(ctrl as IMachineController, baseUU as float) {

    val data = ctrl.customData;
    val map = data.asMap();


    val remainUU = isNull(map["UUAmount"]) ? 0 : map["UUAmount"].asFloat();
    

    if (remainUU < 5000000.0f) {

        val logNumerator = Math.log(5000001.0f - remainUU); 
        val logDenominator = Math.log(5000001.0f);         
        val decayRatio = logNumerator / logDenominator;            
        

        val actualAddUU = Math.floor(1000.0f * decayRatio);
        var finalAddUU = actualAddUU;
        finalAddUU = finalAddUU < 100.0f ? 100.0f : finalAddUU;
        finalAddUU = finalAddUU > 1000.0f ? 1000.0f : finalAddUU;


        map["UUAmount"] = remainUU + finalAddUU;
        if (map["UUAmount"].asFloat() > 5000000.0f) {
            map["UUAmount"] = 5000000.0f;
        }
    }
    

    ctrl.customData = data;
}