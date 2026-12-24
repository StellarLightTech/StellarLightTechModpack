#priority 5501
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.block.IBlockState;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.world.IWorld;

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
import mods.modularmachinery.Sync;

import mods.modularmachinery.MachineUpgradeHelper;
import mods.modularmachinery.MachineUpgradeBuilder;

//
MachineModifier.setMaxThreads("ozone_fluid_terilizing_machine",0);

//
val ozoneInputThreadName = "臭氧注入装置";
val ozoneInputThread = FactoryRecipeThread.createCoreThread(ozoneInputThreadName);
MachineModifier.addCoreThread("ozone_fluid_terilizing_machine", ozoneInputThread);

//
val ClearCraftingThreadName = "臭氧净化装置";
val ClearCraftingThread = FactoryRecipeThread.createCoreThread(ClearCraftingThreadName);
MachineModifier.addCoreThread("ozone_fluid_terilizing_machine", ClearCraftingThread);

//
val CheckThreadName = "臭氧检测线程";
val CheckThread = FactoryRecipeThread.createCoreThread(CheckThreadName);
MachineModifier.addCoreThread("ozone_fluid_terilizing_machine", CheckThread);

//
MMEvents.onControllerGUIRender("ozone_fluid_terilizing_machine", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainO = isNull(map["OAmount"]) ? 0.0f : map["OAmount"].asFloat();
	
    val info as string[] = [
        "§3<♦><♦><♦> 臭氧净水器 <♦><♦><♦>",
        "§f填充臭氧进行净水杀菌操作",
        "§f臭氧超过最大容积会导致阀门爆炸",
        "§9最大容积：§b100000.0mb" ,	
        "§9当前臭氧量：§b" + remainO + "mb" ,
    ];

    event.extraInfo = info;
});



//
RecipeBuilder.newBuilder("ozone_fluid_terilizing_machine_check", "ozone_fluid_terilizing_machine", 20) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        

        val remainO = isNull(map["OAmount"]) ? 0.0f : map["OAmount"].asFloat();
		
        if (remainO <= 100000.0f) {
            event.setFailed("当前气体数量处于安全范围，不会爆炸");
            return;
        }	

    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val pos = ctrl.pos;
        val sjpos = pos.up(2); 
        val sjjpos = pos.up(3); 
		
        val remainO = isNull(map["OAmount"]) ? 0.0f : map["OAmount"].asFloat(); 

        val newO = 0.0f;
		
        map["OAmount"] = newO;

        ctrl.customData = data;
        
        Sync.addSyncTask(function(){
            if (!world.remote) {
                world.setBlockState(<blockstate:minecraft:air>, sjpos); 
                world.setBlockState(<blockstate:minecraft:air>, sjjpos);  
            }
        });
    })
	
    .addRecipeTooltip("臭氧检测线程运行。")
    .addRecipeTooltip("臭氧超过最大容积(100000.0mb)会导致阀门爆炸")
    .setThreadName("臭氧检测线程") 
    .build();


// 
RecipeBuilder.newBuilder("ozone_fluid_terilizing_machine_inputO", "ozone_fluid_terilizing_machine",2)
    .addEnergyPerTickInput(200000)
    .addFluidInput(<liquid:ozone_fluid>*1000)
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("注入臭氧中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        


        val remainO = isNull(map["OAmount"]) ? 0.0f : map["OAmount"].asFloat(); 

        val newO = remainO + 1000.0f;
		

        map["OAmount"] = newO;
		
        ctrl.customData = data;
    })
	
    .addRecipeTooltip("臭氧注入装置运行。")
    .addRecipeTooltip("增加1000.0mb臭氧含量，超过最大容积(100000.0mb)会发生爆炸。")
    .setThreadName("臭氧注入装置")
    .build();
	
// 
RecipeBuilder.newBuilder("ozone_fluid_terilizing_machine_water", "ozone_fluid_terilizing_machine",5)
    .addEnergyPerTickInput(200000)
    .addFluidInput(<liquid:coagulated_purified_water>*3000)
    .addFluidOutput(<liquid:sterile_water>*3000)

    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainO = isNull(map["OAmount"]) ? 0.0f : map["OAmount"].asFloat();

        if (remainO < 1000.0f) {
            event.setFailed("臭氧含量不足！"); 
            return;
        }
    })
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("净化中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        


        val remainO = isNull(map["OAmount"]) ? 0.0f : map["OAmount"].asFloat(); 

        val newO = Math.max(remainO - 1000.0f, 0.0f);
		

        map["OAmount"] = newO;
        ctrl.customData = data;
    })
	
    .addRecipeTooltip("臭氧净化装置运行。")
    .addRecipeTooltip("消耗1000.0mb臭氧含量净化3000.0mb絮凝净水。")
    .setThreadName("臭氧净化装置")
    .build();