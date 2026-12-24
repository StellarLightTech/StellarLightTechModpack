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



//
MachineModifier.setMaxThreads("slam_matrix",0);

//
val CraftThreadName = "湮灭矩阵";
val CraftThread = FactoryRecipeThread.createCoreThread(CraftThreadName);
MachineModifier.addCoreThread("slam_matrix", CraftThread);

//
val InputPThreadName = "正物质输入仓";
val InputPThread = FactoryRecipeThread.createCoreThread(InputPThreadName);
MachineModifier.addCoreThread("slam_matrix", InputPThread);

//
val InputAThreadName = "反物质输入仓";
val InputAThread = FactoryRecipeThread.createCoreThread(InputAThreadName);
MachineModifier.addCoreThread("slam_matrix", InputAThread);

//
val ModFinalThreadName = "矩阵单元处理器";
val ModFinalThread = FactoryRecipeThread.createCoreThread(ModFinalThreadName);
MachineModifier.addCoreThread("slam_matrix", ModFinalThread);

MMEvents.onControllerGUIRender("slam_matrix", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();

    // ===================== 采矿矩阵单元 =====================
    val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();

    val MartixSpeed = remainHasA + 1.0f;
	
    val remainHasHP = isNull(map["HasHP"]) ? 0.0f : map["HasHP"].asFloat();
    val remainHasHA = isNull(map["HasHA"]) ? 0.0f : map["HasHA"].asFloat();
			
    var info as string[] = [
        "§8<♦><♦><♦> 拉格朗日屏蔽湮灭矩阵 <♦><♦><♦>",
        "§f通过安装微缩拉格朗日屏蔽湮灭矩阵",
        "§f来进行提高倍率，最多额外安装八个",
        "§9正物质含量：§b" + remainHasHP +"§3/50000000.0mb",
        "§9反物质含量：§b" + remainHasHA +"§3/50000000.0mb",
        "§9矩阵单元：§b" + MartixSpeed,
        "§9产能类型：§bbio",
    ];

    event.extraInfo = info;
});
	


    // ===================== 安装矩阵单元 =====================
    RecipeBuilder.newBuilder("slam_matrixmodin", "slam_matrix",100)
        .addItemInput(<stlpigmod:mini_slam_module> * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
			
            if (remainHasA >= 7.9f) {
                event.setFailed("当前投入的微缩拉格朗日屏蔽矩阵已满八个，无法继续投入！"); 
                return;
            }
			
        })
		
		
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
			val NewA = Math.min(remainHasA + 1.0f, 8.0f);
            map["HasA"] = NewA;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("矩阵单元处理器运行。")
        .addRecipeTooltip("投入微缩拉格朗日屏蔽湮灭矩阵以提高矩阵单元数")
        .addRecipeTooltip("最多安装八个")
        .setThreadName("矩阵单元处理器")
        .build();

    // ===================== 拆除矩阵单元 =====================
    RecipeBuilder.newBuilder("slam_matrixmodout", "slam_matrix", 100)
        .addItemInput(<enderio:item_yeta_wrench> * 1)
        .addItemOutput(<stlpigmod:mini_slam_module> * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();

            if (remainHasA <= 1.0f) {
                event.setFailed("当前未投入微缩拉格朗日屏蔽矩阵，无法拆除！");
                return;
            }
        })
        .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
			val NewA = Math.max(remainHasA - 1.0f, 0.0f);
            map["HasA"] = NewA;
            ctrl.customData = data; 
        })
        .addRecipeTooltip("矩阵单元处理器运行。")
        .addRecipeTooltip("投入以太扳手拆除微缩拉格朗日屏蔽湮灭矩阵")
        .addRecipeTooltip("以降低矩阵单元数。")
        .setThreadName("矩阵单元处理器")
        .build();

    // ===================== 发电 =====================
    RecipeBuilder.newBuilder("slam_matrixmod_energy", "slam_matrix", 40)
        .addFluidPerTickOutput(<liquid:stlpig_bio> * 1)
		
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();
            val remainHasHP = isNull(map["HasHP"]) ? 0.0f : map["HasHP"].asFloat();
            val remainHasHA = isNull(map["HasHA"]) ? 0.0f : map["HasHA"].asFloat();
			
            val MartixSpeed = remainHasA + 1.0f;
	
            if (remainHasHP <= MartixSpeed * 2500.0f || remainHasHA <= MartixSpeed * 2500.0f) {
                event.setFailed("当前正物质或者反物质含量不足，需要两者含量均至少有" + MartixSpeed * 2500.0f + "！");
                return;
            }
        })
		
    .addFactoryStartHandler(function(event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val bl = event.factoryRecipeThread;
        val data = ctrl.customData;
        val map = data.asMap();
	
        val remainHasA = isNull(map["HasA"]) ? 0.0f : map["HasA"].asFloat();

        val MartixSpeed = (remainHasA + 1.0f) * 185.0f;
	
        bl.addModifier("efficiency", RecipeModifierBuilder.create("modularmachinery:fluid", "output", MartixSpeed , 1, false).build());
		
            val remainHasHP = isNull(map["HasHP"]) ? 0.0f : map["HasHP"].asFloat();
            val remainHasHA = isNull(map["HasHA"]) ? 0.0f : map["HasHA"].asFloat();
			val FinalNeed = 2500.0f * MartixSpeed;
			val newHP = Math.max(remainHasHP - FinalNeed, 0.0f);
			val newHA = Math.max(remainHasHA - FinalNeed, 0.0f);
			
            map["HasHP"] = newHP;
            map["HasHA"] = newHA;
			
            ctrl.customData = data; 
    })
        .addRecipeTooltip("湮灭矩阵运行")
        .addRecipeTooltip("可以通过安装微缩拉格朗日屏蔽湮灭矩阵")
        .addRecipeTooltip("来进行提高倍率，最多额外安装八个")
        .addRecipeTooltip("基础消耗量：2500.0mb正物质 + 2500.0mb反物质")
        .addRecipeTooltip("发电公式：矩阵单元 * 185.0bio")
        .addRecipeTooltip("物质消耗：矩阵单元 * 基础消耗量")
        .setThreadName("湮灭矩阵")
        .build();

    // ===================== 输入 =====================
	
	//
    RecipeBuilder.newBuilder("slam_matrixmod_hp", "slam_matrix", 2)
        .addFluidInput(<liquid:liquidhydrogen> * 2500)
		
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainHasHP = isNull(map["HasHP"]) ? 0.0f : map["HasHP"].asFloat();
        
        val newHP = Math.min(remainHasHP + 2500.0f, 50000000.0f);
		
        map["HasHP"] = newHP;
        ctrl.customData = data;
		
    })
	
        .addRecipeTooltip("正物质输入仓运行")
        .addRecipeTooltip("向矩阵内输入正物质2500.0mb")
        .setThreadName("正物质输入仓")
        .build();
		
	//
    RecipeBuilder.newBuilder("slam_matrixmod_ha", "slam_matrix", 2)
        .addFluidInput(<liquid:anti_hydrogen> * 2500)
		
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        val remainHasHA = isNull(map["HasHA"]) ? 0.0f : map["HasHA"].asFloat();
        
        val newHA = Math.min(remainHasHA + 2500.0f, 50000000.0f);
		
        map["HasHA"] = newHA;
        ctrl.customData = data;
		
    })
	
        .addRecipeTooltip("反物质输入仓运行")
        .addRecipeTooltip("向矩阵内输入反物质2500.0mb")
        .setThreadName("反物质输入仓")
        .build();

