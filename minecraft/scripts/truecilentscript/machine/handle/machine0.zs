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
MachineModifier.setMaxThreads("particlesuper",0);

//
val SuperCraftingThreadName = "物质超能化产线";
val SuperCraftingThread = FactoryRecipeThread.createCoreThread(SuperCraftingThreadName);
MachineModifier.addCoreThread("particlesuper", SuperCraftingThread);


//
val PRAcidInputThreadName = "海晶酸输入总线";
val PRAcidInputThread = FactoryRecipeThread.createCoreThread(PRAcidInputThreadName);
MachineModifier.addCoreThread("particlesuper", PRAcidInputThread);

//
MMEvents.onControllerGUIRender("particlesuper", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
    var info as string[] = [
        "§b<♦><♦><♦> 微粒超能器 <♦><♦><♦>",
        "§f输入海晶酸改变超能粒子场",
        "§f超能粒子场到一定数值才可合成",
        "§f合成会降低一定的超能粒子场密度",
        "§9超能粒子场密度：§b" + remainUU + "§9/5000000.0",
    ];

    if (remainUU < 5000.0f) {
        info += "§e 当前超能粒子场密度过低。";
    }

    event.extraInfo = info;
});

//
RecipeBuilder.newBuilder("particlesuper1", "particlesuper",2)
	.addEnergyPerTickInput(150000000)
	.addItemInput(<matteroverdrive:tritanium_ingot>*1)
	.addItemOutput(<contenttweaker:super_tritanium_ingot>*1)

    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();

        if (remainUU < 50000.0f) {
            event.setFailed("超能粒子场不足！"); 
            return;
        }
    })

    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        val newUU = Math.max(remainUU - 2000.0f, 0.0f);
        
        map["UUAmount"] = newUU;
        ctrl.customData = data; 
    })
    .addRecipeTooltip("物质超能化产线运行。")
    .addRecipeTooltip("超能粒子场密度大于50000才可运作。")
    .addRecipeTooltip("每次合成降低2000超能粒子场密度。")
    .setThreadName(SuperCraftingThreadName)
    .build();
	
//
RecipeBuilder.newBuilder("particlesuper2", "particlesuper",2)
	.addEnergyPerTickInput(150000000)
	.addItemInput(<contenttweaker:high_speed_steel_ingot>*1)
	.addItemOutput(<contenttweaker:prismarine_steel>*1)

    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();

        if (remainUU < 100000.0f) {
            event.setFailed("超能粒子场不足！"); 
            return;
        }
    })

    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        val newUU = Math.max(remainUU - 3500.0f, 0.0f);
        
        map["UUAmount"] = newUU;
        ctrl.customData = data; 
    })
    .addRecipeTooltip("物质超能化产线运行。")
    .addRecipeTooltip("超能粒子场密度大于100000才可运作。")
    .addRecipeTooltip("每次合成降低3500超能粒子场密度。")
    .setThreadName(SuperCraftingThreadName)
    .build();
	
//
RecipeBuilder.newBuilder("particlesuper3", "particlesuper",2)
	.addEnergyPerTickInput(150000000)
	.addItemInput(<contenttweaker:naquadah_chunk>*1)
	.addItemOutput(<contenttweaker:super_naquadah_chunk>*1)

    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();

        if (remainUU < 125000.0f) {
            event.setFailed("超能粒子场不足！"); 
            return;
        }
    })

    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainUU = isNull(map["UUAmount"]) ? 0.0f : map["UUAmount"].asFloat();
        val newUU = Math.max(remainUU - 2750.0f, 0.0f);
        
        map["UUAmount"] = newUU;
        ctrl.customData = data; 
    })
    .addRecipeTooltip("物质超能化产线运行。")
    .addRecipeTooltip("超能粒子场密度大于125000才可运作。")
    .addRecipeTooltip("每次合成降低2750超能粒子场密度。")
    .setThreadName(SuperCraftingThreadName)
    .build();
		
//
RecipeBuilder.newBuilder("particlesuperPRAcidInput1", "particlesuper",10)
    .addFluidInput(<liquid:prismatic_acid>*100)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        if (checkMaxUU(event.controller.customData.asMap())) {
            event.setFailed("超能粒子场已到最大值！");
        }
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val thread = event.factoryRecipeThread;
        
        thread.setStatusInfo("添加海晶酸完成！");
        
        if (!checkMaxUU(ctrl.customData.asMap())) {
            addUU(ctrl, 1000.0f);
        }
    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("添加海晶酸中...");
        
        if (checkMaxUU(event.controller.customData.asMap())) {
            event.factoryRecipeThread.activeRecipe.tick = event.factoryRecipeThread.activeRecipe.totalTick;
        }
    })
    .addRecipeTooltip("海晶酸输入总线运行。")
    .addRecipeTooltip("增加的密度 = 1000×[ln(最大容量-当前密度+1)/ln (最大容量+1)]。")
    .setThreadName(PRAcidInputThreadName)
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