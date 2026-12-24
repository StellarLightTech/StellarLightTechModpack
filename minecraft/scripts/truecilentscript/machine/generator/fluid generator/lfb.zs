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
import mods.modularmachinery.RecipeAdapterBuilder;
 
import crafttweaker.entity.IEntity;
import crafttweaker.entity.IEntityDefinition;

import crafttweaker.block.IBlock;
import crafttweaker.item.IItemDefinition;

import mods.modularmachinery.MachineStructureFormedEvent;
import mods.modularmachinery.MachineController;
import mods.modularmachinery.BlockArrayBuilder;
import mods.modularmachinery.BlockArray;
import mods.modularmachinery.MachineRegistry;
import mods.modularmachinery.MultiBlockModifierReplacement;
import mods.modularmachinery.MachineBuilder;
import mods.modularmachinery.MultiblockModifierBuilder;
import mods.modularmachinery.RecipeEvent;
import mods.modularmachinery.RecipeTickEvent;

//范围判定函数
    function pd(ctrl as IMachineController,block as IBlock,pdfw1 as int[],pdfw2 as int[],tag as IData = null) as bool{
        val data = ctrl.customData;
        val pos = ctrl.pos;
        val map = data.asMap();
        val world = ctrl.world;
        if (!isNull(map["ycpos"])){
            val ycpos = map["ycpos"].asIntArray();
            val x = ycpos[0];
            val y = ycpos[1];
            val z = ycpos[2];
            val blockstate = world.getBlock(IBlockPos.create(x,y,z));
            if (blockstate.definition.id == block.definition.id && blockstate.meta == block.meta){
                if (!isNull(tag)){
                    if (!isNull(blockstate.data) && (blockstate.data has tag)){
                        return true;
                    } else {ctrl.customData = (data - ({ycpos : [0,0,0]} as IData));}
                } else {
                    return true;
                }
            } else {ctrl.customData = (data - ({ycpos : [0,0,0]} as IData));}
        }
        var pdjg as bool = false;
        for x in (pos.x + pdfw1[0]) to (pos.x + pdfw2[0] + 1){
            for y in Math.clamp((pos.y + pdfw1[1]),0,255) to (Math.clamp((pos.y + pdfw2[1]),0,255) + 1){
                for z in (pos.z + pdfw1[2]) to (pos.z + pdfw2[2] + 1){
                    val blockstate = world.getBlock(IBlockPos.create(x,y,z));
                    if (blockstate.definition.id == block.definition.id && blockstate.meta == block.meta){
                        if (!isNull(tag)){
                            if (!isNull(blockstate.data)){pdjg = (blockstate.data has tag);}
                        } else {
                            pdjg = true;
                        }
                    }
                    if (pdjg){ctrl.customData = (data + ({ ycpos : [x,y,z] } as IData));break;}}
                if (pdjg){break;}}
            if (pdjg){break;}}
        return pdjg;
    }
function getBlocksInPattern(item as IItemStack,poss as IBlockPos[],ctrl as IMachineController) as int {
    var value = 0;
    for posc in poss {
        val world = ctrl.world;
        val pos = ctrl.pos.add(posc.x,posc.y,posc.z);
        if (world.getBlock(pos).definition.id == item.asBlock().definition.id){
            value += 1;
        }
    }
    return value;
}

//
MachineModifier.setMaxThreads("large_fermenter_b",0);


//
val CheckThreadName = "发酵罐检测装置";
val CheckThread = FactoryRecipeThread.createCoreThread(CheckThreadName);
MachineModifier.addCoreThread("large_fermenter_b", CheckThread);

MMEvents.onControllerGUIRender("large_fermenter_b", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();


    var info as string[] = [
        "§d<♦><♦><♦> 大型发酵罐 <♦><♦><♦>",
        "§f拥有8条发酵并行线程",
        "§9发酵罐状态：§b" + remainHole + "§3(范围内罐子数量，需至少4.0)", // 正常显示统计结果
    ];

    // 修复3：合理的温度过低判断（针对remainBio，而非remainHasMain）
     if (remainHole < 1.0f) { 
        info += "§c 附近没发酵罐，无法运行！";
    }

    event.extraInfo = info;
});
		
// ===================== 发酵罐检测 =====================
//
RecipeBuilder.newBuilder("large_fermenter_b_check", "large_fermenter_b",400)
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val world = ctrl.world;
        val pos = ctrl.pos;
        val targetBlock = <blockstate:cuisine:jar>.block;
        val dhfw1 as int[] = [-8, -8, -8];
        val dhfw2 as int[] = [8, 8, 8];

        var HoleNum = 0.0f; 
        if (!isNull(targetBlock)) {
            for x in (pos.x + dhfw1[0]) to (pos.x + dhfw2[0]) + 1 {
                for y in Math.clamp((pos.y + dhfw1[1]), 0, 255) to Math.clamp((pos.y + dhfw2[1]), 0, 255) + 1 {
                    for z in (pos.z + dhfw1[2]) to (pos.z + dhfw2[2]) + 1 {
                        val blockPos = IBlockPos.create(x, y, z);
                        val blockstate = world.getBlock(blockPos);
                        if (blockstate.definition.id == targetBlock.definition.id) {
                            HoleNum += 1.0f; 
                        }
                    }
                }
            }
        } 

        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        val newHole = HoleNum;
        map["HoleAmount"] = newHole; 
        ctrl.customData = data;      
    }) 
	
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("检测附近的发酵罐中...");
    })
    .addRecipeTooltip("发酵罐检测装置运行。")
    .addRecipeTooltip("每个周期检测仪器以控制器为中心的")
    .addRecipeTooltip("16m为棱长的立方体内罐子数量")
    .setThreadName("发酵罐检测装置")
    .build();
	
// ===================== 合成 =====================

function registerForgeRecipe(threadId as string, Need as float) {
    val threadDisplayName = "发酵仓 #" + threadId; 
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("large_fermenter_b", HotNumThread); 
	
//
RecipeBuilder.newBuilder("large_fermenter_b_make1" + "_" + threadId, "large_fermenter_b",5)
    .addItemInput(<minecraft:apple>*1)
    .addFluidInput(<liquid:ic2distilled_water>*100)
    .addFluidOutput(<liquid:fruit_vinegar>*10)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的发酵罐数量不符合条件，无法运行！"); 
            return;
        }

    })

	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("发酵中...");
        })
        .addRecipeTooltip("发酵仓运行")
		.setThreadName(threadDisplayName)
        .build();

//
RecipeBuilder.newBuilder("large_fermenter_b_make2" + "_" + threadId, "large_fermenter_b",5)
    .addItemInput(<minecraft:golden_apple>*1)
    .addFluidInput(<liquid:ic2distilled_water>*100)
    .addFluidOutput(<liquid:fruit_vinegar>*20)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的发酵罐数量不符合条件，无法运行！"); 
            return;
        }

    })

	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("发酵中...");
        })
        .addRecipeTooltip("发酵仓运行")
		.setThreadName(threadDisplayName)
        .build();

//
RecipeBuilder.newBuilder("large_fermenter_b_make3" + "_" + threadId, "large_fermenter_b",5)
    .addItemInput(<minecraft:golden_apple:1>*1)
    .addFluidInput(<liquid:ic2distilled_water>*100)
    .addFluidOutput(<liquid:fruit_vinegar>*100)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的发酵罐数量不符合条件，无法运行！"); 
            return;
        }

    })

	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("发酵中...");
        })
        .addRecipeTooltip("发酵仓运行")
		.setThreadName(threadDisplayName)
        .build();

//
RecipeBuilder.newBuilder("large_fermenter_b_make4" + "_" + threadId, "large_fermenter_b",5)
    .addItemInput(<minecraft:melon>*1)
    .addFluidInput(<liquid:ic2distilled_water>*100)
    .addFluidOutput(<liquid:fruit_vinegar>*5)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的发酵罐数量不符合条件，无法运行！"); 
            return;
        }

    })

	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("发酵中...");
        })
        .addRecipeTooltip("发酵仓运行")
		.setThreadName(threadDisplayName)
        .build();

//
RecipeBuilder.newBuilder("large_fermenter_b_make5" + "_" + threadId, "large_fermenter_b",5)
    .addItemInput(<minecraft:melon_block>*1)
    .addFluidInput(<liquid:ic2distilled_water>*100)
    .addFluidOutput(<liquid:fruit_vinegar>*50)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		
        val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
        if (remainHole < 1.0f) {
            event.setFailed("指定区域内的发酵罐数量不符合条件，无法运行！"); 
            return;
        }

    })

	
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            event.factoryRecipeThread.setStatusInfo("发酵中...");
        })
        .addRecipeTooltip("发酵仓运行")
		.setThreadName(threadDisplayName)
        .build();




}




registerForgeRecipe("0",0.0f);
registerForgeRecipe("1",1.0f);
registerForgeRecipe("2",2.0f);
registerForgeRecipe("3",3.0f);
registerForgeRecipe("4",4.0f);
registerForgeRecipe("5",5.0f);
registerForgeRecipe("6",6.0f);
registerForgeRecipe("7",7.0f);