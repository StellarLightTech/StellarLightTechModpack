#priority 5501
#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.data.IData;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.oredict.IOreDictEntry;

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

import crafttweaker.block.IBlock;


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
MachineModifier.setMaxThreads("blackholeseeker",0);

//
val CheckThreadName = "力场检测装置";
val CheckThread = FactoryRecipeThread.createCoreThread(CheckThreadName);
MachineModifier.addCoreThread("blackholeseeker", CheckThread);


MMEvents.onControllerGUIRender("blackholeseeker", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
	
    val remainHole = isNull(map["HoleAmount"]) ? 0.0f : map["HoleAmount"].asFloat();
	


    var info as string[] = [
        "§8<♦><♦><♦> 黑洞力场检测器 <♦><♦><♦>",
        "§f检测控制器附近的黑洞力场数目",
        "§9力场状态：§b" + remainHole + "§3(检测范围内黑洞力场数量)"

    ];

    if (remainHole < 1.0f) { 
        info += "§c 附近没黑洞力场！";
    } 

    event.extraInfo = info;
});
		
		
// ===================== 力场检测 =====================
//
RecipeBuilder.newBuilder("blackholeseeker_check", "blackholeseeker",200)
    .addEnergyPerTickInput(200000000)
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
		
        val world = ctrl.world;
        val pos = ctrl.pos;
        val targetBlock = <blockstate:stellarlight:darkhole>.block;
        val dhfw1 as int[] = [-16, -16, -16];
        val dhfw2 as int[] = [16, 16, 16];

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
        thread.setStatusInfo("检测附近的黑洞力场中...");
    })
    .addRecipeTooltip("力场检测装置运行。")
    .addRecipeTooltip("每个周期检测仪器以控制器为中心的")
    .addRecipeTooltip("32m为棱长的立方体内黑洞力场数量")
    .setThreadName("力场检测装置")
    .build();

