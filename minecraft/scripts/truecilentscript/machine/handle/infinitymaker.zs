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
MachineModifier.setMaxThreads("infinity_tower",0);

//
val CraftAThreadName = "催化剂激发机";
val CraftAThread = FactoryRecipeThread.createCoreThread(CraftAThreadName);
MachineModifier.addCoreThread("infinity_tower", CraftAThread);




MMEvents.onControllerGUIRender("infinity_tower", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();

    val MainName = isNull(map["MainName"]) ? "凝聚星-铁" : map["MainName"].asString();

    var info as string[] = [
        "§b<♦><♦><♦> 无尽催化塔 <♦><♦><♦>",
        "§f用多种凝聚星分布激发无尽催化剂",
        "§9制造状态特征码：§b" + remainType,
        "§9下一步所需凝聚星：§b" + MainName,
    ];

    event.extraInfo = info;
});
		
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, type as float, MainName as string, nextMainName as string) {
    RecipeBuilder.newBuilder("infinity_towerring_" + recipeIdSuffix, "infinity_tower",2)
	.addEnergyPerTickInput(500000)
		.addItemInput(<stlpigmod:crude_infinity_catalyze>)
        .addItemInput(MainItem * 1).setChance(0.0)
		.addItemOutput(<stlpigmod:crude_infinity_catalyze>)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();

            if (remainType != type) {
                event.setFailed("催化剂当前不应使用" + MainName + "激发！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();

            val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
            val MainName = isNull(map["MainName"]) ? "凝聚星-铁" : map["MainName"].asString();
            val MainNameStr = nextMainName;
			val nextID = Math.min(remainType + 1.0f, 14.0f);
            map["MainName"] = MainNameStr;
            map["TypeAmount"] = nextID;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("催化剂激发机运行。")
        .addRecipeTooltip("仅制造状态特征码为" + type + "可运作。")
        .addRecipeTooltip("使用" + MainName + "激发无尽催化剂")
        .addRecipeTooltip("能量消耗：400.0Bio/t。")
		.setThreadName("催化剂激发机")
        .build();
		
}
		

// ===================== 注册线圈 =====================
registerMainRecipe("000", <avaritia:singularity>, 0.0f, "凝聚星-铁", "凝聚星-金");
registerMainRecipe("001", <avaritia:singularity:1>, 1.0f, "凝聚星-金", "凝聚星-青金石");
registerMainRecipe("002", <avaritia:singularity:2>, 2.0f, "凝聚星-青金石", "凝聚星-红石");
registerMainRecipe("003", <avaritia:singularity:3>, 3.0f, "凝聚星-红石", "凝聚星-下界石英");
registerMainRecipe("004", <avaritia:singularity:4>, 4.0f, "凝聚星-下界石英", "凝聚星-铜");
registerMainRecipe("005", <avaritia:singularity:5>, 5.0f, "凝聚星-铜", "凝聚星-锡");
registerMainRecipe("006", <avaritia:singularity:6>, 6.0f, "凝聚星-锡", "凝聚星-铅");
registerMainRecipe("007", <avaritia:singularity:7>, 7.0f, "凝聚星-铅", "凝聚星-银");
registerMainRecipe("008", <avaritia:singularity:8>, 8.0f, "凝聚星-银", "凝聚星-镍");
registerMainRecipe("009", <avaritia:singularity:9>, 9.0f, "凝聚星-镍", "凝聚星-钻石");
registerMainRecipe("010", <avaritia:singularity:10>, 10.0f, "凝聚星-钻石", "凝聚星-绿宝石");
registerMainRecipe("011", <avaritia:singularity:11>, 11.0f, "凝聚星-绿宝石", "凝聚星-铂");
registerMainRecipe("012", <avaritia:singularity:13>, 12.0f, "凝聚星-铂", "凝聚星-铱");
registerMainRecipe("013", <avaritia:singularity:14>, 13.0f, "凝聚星-铱", "凝聚星-铝");


RecipeBuilder.newBuilder("infinity_towerring_" + "014", "infinity_tower",2)
	.addEnergyPerTickInput(500000)
		.addItemInput(<stlpigmod:crude_infinity_catalyze>)
        .addItemInput(<stlpigmod:aluminium_singularity> * 1).setChance(0.0)
		.addItemOutput(<avaritia:resource:5>)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();

            if (remainType != 14.0f) {
                event.setFailed("催化剂当前不应使用" + "凝聚星-铝" + "激发！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainType = isNull(map["TypeAmount"]) ? 0.0f : map["TypeAmount"].asFloat();
            val MainName = isNull(map["MainName"]) ? "凝聚星-铁" : map["MainName"].asString();
            val MainNameStr = "凝聚星-铁";
			val nextID = 0.0f;
            map["MainName"] = MainNameStr;
            map["TypeAmount"] = nextID;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("催化剂激发机运行。")
        .addRecipeTooltip("仅制造状态特征码为" + "14.0" + "可运作。")
        .addRecipeTooltip("使用" + "凝聚星-铝" + "激发无尽催化剂")
        .addRecipeTooltip("能量消耗：400.0Bio/t。")
		.setThreadName("催化剂激发机")
        .build();
