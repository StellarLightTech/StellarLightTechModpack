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
MachineModifier.setMaxThreads("bettereio",0);

//
val RingInputThreadName = "线圈装配器";
val RingInputThread = FactoryRecipeThread.createCoreThread(RingInputThreadName);
MachineModifier.addCoreThread("bettereio", RingInputThread);

//
val RingOutputThreadName = "线圈拆除器";
val RingOutputThread = FactoryRecipeThread.createCoreThread(RingOutputThreadName);
MachineModifier.addCoreThread("bettereio", RingOutputThread);

//
val MainInputThreadName = "电容装配器";
val MainInputThread = FactoryRecipeThread.createCoreThread(MainInputThreadName);
MachineModifier.addCoreThread("bettereio", MainInputThread);

//
val MainOutputThreadName = "电容拆除器";
val MainOutputThread = FactoryRecipeThread.createCoreThread(MainOutputThreadName);
MachineModifier.addCoreThread("bettereio", MainOutputThread);


//
val ExtraHeatInputThreadName = "热源输入装置";
val ExtraHeatInputThread = FactoryRecipeThread.createCoreThread(ExtraHeatInputThreadName);
MachineModifier.addCoreThread("bettereio", ExtraHeatInputThread);


MMEvents.onControllerGUIRender("bettereio", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
    val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();

    // 修复2：线圈名称读取小写coilName（和配方赋值一致）
    val coilName = isNull(map["coilName"]) ? "无" : map["coilName"].asString();

    val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
    val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();

    val MainName = isNull(map["MainName"]) ? "无" : map["MainName"].asString();
	
    var info as string[] = [
        "§5<♦><♦><♦> 末地锻炉 <♦><♦><♦>",
        "§f安装线圈后才可进行熔炼操作",
        "§f熔炼需要达到3000℃才可进行",
        "§f此熔炉具有最大128并行功能",
        "§9电容状态：§b" + remainHasMain + "§3(1.0代表已安装电容)",
        "§9主机类型：§b" + MainName + "§3（最大线程" + MainMaxAmount + "§3条）",
        "§9线圈状态：§b" + remainHasRing + "§3(1.0代表已安装线圈)",
        "§9已装线圈：§b" + coilName + "§3（" + RingTAmount + "§3℃）",
        "§9当前温度：§b" + remainHeat + "§3℃/" + RingTAmount + "℃" // 补全单位，更规范
    ];

    // 修复3：合理的温度过低判断（针对remainHeat，而非remainHasRing）
    if (remainHasRing >= 1.0f && remainHeat < 400.0f) { // 已装线圈但温度<400℃才提示
        info += "§c 当前温度过低！";
    } else if (remainHasRing < 1.0f) { // 未装线圈提示
        info += "§c 未安装线圈，无法升温！";
    }

    event.extraInfo = info;
});
		
		
//
function registerMainRecipe(recipeIdSuffix as string, MainItem as IItemStack, MainTemp as float, MainName as string, MainID as float) {
    RecipeBuilder.newBuilder("bettereiomainring_" + recipeIdSuffix, "bettereio",100)
        .addItemInput(MainItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();

            if (remainHasMain > 0.9f) {
                event.setFailed("已安装电容，无法再投入电容！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
            val newHasMain = "1.0f";
            val newMainMax = MainTemp as string;
            val MainNameStr = MainName;
			
            val remainMain = isNull(map["MainAmount"]) ? 0.0f : map["MainAmount"].asFloat();

            map["HasMainAmount"] = newHasMain;
            map["MainMaxAmount"] = newMainMax;
            map["MainName"] = MainNameStr;
            map["MainAmount"] = MainID;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("电容装配器运行。")
        .addRecipeTooltip("仅未安装电容时可运作。")
        .addRecipeTooltip("安装" + MainName + "，允许" + MainTemp + "线程用于合成")
		.setThreadName("电容装配器")
        .build();
		
    RecipeBuilder.newBuilder("bettereiomainring_Out_" + recipeIdSuffix, "bettereio",100)
        .addItemInput(<enderio:item_yeta_wrench> * 1)
        .addItemOutput(MainItem * 1)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val remainMain = isNull(map["MainAmount"]) ? 0.0f : map["MainAmount"].asFloat();
			
            if (remainHasMain < 1.0f) {
                event.setFailed("未安装电容，无法拆除！"); 
                return;
            }
			if (remainMain != MainID) {
                event.setFailed("！"); 
                return;
            }
        })
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();
            val newHasMain = "0.0f";
            val newMainMax = MainTemp as string;
            val MainNameStr = MainName;
			
            val remainMain = isNull(map["MainAmount"]) ? 0.0f : map["MainAmount"].asFloat();
			
            map["HasMainAmount"] = newHasMain;
            map["MainMaxAmount"] = 0.0f;
            map["MainName"] = "无";
            map["MainAmount"] = 0.0f;
			
            ctrl.customData = data; 
        })

        .addRecipeTooltip("电容拆除器运行。")
        .addRecipeTooltip("仅安装拆除时可运作。")
        .addRecipeTooltip("弹出" + MainName)
		.setThreadName("电容拆除器")
        .build();
}
	
    
// ===================== 注册电容 =====================
registerMainRecipe("001", <enderio:item_capacitor_grainy>, 4.0f, "基岩粉电容", 1.0f);
registerMainRecipe("002", <enderio:item_basic_capacitor>, 8.0f, "基础电容", 2.0f);
registerMainRecipe("003", <enderio:item_capacitor_silver>, 8.0f, "银质电容", 3.0f);
registerMainRecipe("004", <enderio:item_basic_capacitor:1>, 16.0f, "双层电容", 4.0f);
registerMainRecipe("005", <enderio:item_capacitor_energetic_silver>, 16.0f, "充能银电容", 5.0f);
registerMainRecipe("006", <enderio:item_basic_capacitor:2>, 24.0f, "八位电容", 6.0f);
registerMainRecipe("007", <enderio:item_capacitor_vivid>, 24.0f, "生动电容", 7.0f);
registerMainRecipe("008", <enderio:item_capacitor_crystalline>, 32.0f, "晶化电容", 8.0f);
registerMainRecipe("009", <enderio:item_capacitor_melodic>, 48.0f, "旋律电容", 9.0f);
registerMainRecipe("010", <enderio:item_capacitor_totemic>, 64.0f, "不死图腾电容", 10.0f);
registerMainRecipe("011", <enderio:item_capacitor_stellar>, 96.0f, "恒星电容", 11.0f);
registerMainRecipe("012", <enderio:item_capacitor_blackhole>, 128.0f, "黑洞电容", 12.0f);

//
function registerCoilRecipe(recipeIdSuffix as string, coilItem as IItemStack, coilTemp as float, coilName as string, coilID as float) {
		
		
    RecipeBuilder.newBuilder("bettereioring_" + recipeIdSuffix, "bettereio",100)
        .addItemInput(coilItem * 16)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();

            if (remainHasRing > 0.9f) {
                event.setFailed("已安装线圈，无法再投入线圈材料！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            val newHasRing = "1.0f";
            val newRingT = coilTemp as string;
            val coilNameStr = coilName;
			
            val remainCoil = isNull(map["CoilAmount"]) ? 0.0f : map["CoilAmount"].asFloat();

            map["HasRingAmount"] = newHasRing;
            map["RingTAmount"] = newRingT;
            map["coilName"] = coilNameStr;
            map["CoilAmount"] = coilID;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("线圈选择装置运行。")
        .addRecipeTooltip("仅未安装线圈时可运作。")
        .addRecipeTooltip("安装" + coilName + "，温度上限" + coilTemp + "℃")
		.setThreadName("线圈装配器")
        .build();
		
		
    RecipeBuilder.newBuilder("bettereioring_Out_" + recipeIdSuffix, "bettereio",100)
        .addItemInput(<contenttweaker:coil_out> * 1)
        .addItemOutput(coilItem * 64)
        .addItemOutput(coilItem * 64)
        .addItemOutput(coilItem * 20)
        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainCoil = isNull(map["CoilAmount"]) ? 0.0f : map["CoilAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法拆除！"); 
                return;
            }
			if (remainCoil != coilID) {
                event.setFailed("！"); 
                return;
            }
			
        })
        .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();



            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
            val newHasRing = "0.0f";
            val newRingT = coilTemp as string;
            val coilNameStr = coilName;

            map["HasRingAmount"] = newHasRing;
            map["RingTAmount"] = 0.0f;
            map["coilName"] = "无";
			map["CoilAmount"] = 0.0f;
			
		    val HeatAmount = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
			map["HeatAmount"] = 0.0f;
            ctrl.customData = data; 
        })

        .addRecipeTooltip("线圈拆除装置运行。")
        .addRecipeTooltip("仅安装线圈时可运作。")
        .addRecipeTooltip("弹出" + coilName)
		.setThreadName("线圈拆除器")
        .build();

}
	
    
// ===================== 注册线圈 =====================
registerCoilRecipe("001", <ic2:ingot:5>, 800.0f, "钢线圈", 1.0f);
registerCoilRecipe("002", <enderio:item_alloy_ingot:6>, 900.0f, "玄钢线圈", 2.0f);
registerCoilRecipe("003", <aoa3:emberstone_ingot>, 1150.0f, "余烬线圈", 3.0f);
registerCoilRecipe("004", <avaritia:resource:1>, 2000.0f, "水晶矩阵线圈", 4.0f);
registerCoilRecipe("005", <stellarlightresurrection:netherite_ingot>, 1800.0f, "下界合金线圈", 5.0f);
registerCoilRecipe("006", <nuclearcraft:alloy:1>, 1200.0f, "高强合金线圈", 6.0f);
registerCoilRecipe("007", <nuclearcraft:alloy:10>, 1900.0f, "极端合金线圈", 7.0f);
registerCoilRecipe("008", <nuclearcraft:alloy:11>, 2100.0f, "导热合金线圈", 8.0f);
registerCoilRecipe("009", <enderio:item_alloy_endergy_ingot:3>, 11000.0f, "恒星合金线圈", 9.0f);
registerCoilRecipe("010", <contenttweaker:ingot_xeraphinite>, 10500.0f, "绿龙晶线圈", 10.0f);
registerCoilRecipe("011", <contenttweaker:sky_metal>, 9000.0f, "天空金属线圈", 11.0f);
registerCoilRecipe("012", <draconicevolution:draconic_ingot>, 3400.0f, "觉醒龙线圈", 12.0f);
registerCoilRecipe("013", <avaritia:resource:6>, 7500.0f, "无尽线圈", 13.0f);
registerCoilRecipe("014", <botanicadds:gaiasteel_ingot>, 3300.0f, "盖亚钢线圈", 14.0f);
registerCoilRecipe("015", <deepmoblearning:glitch_infused_ingot>, 3000.0f, "故障灌注线圈", 15.0f);
registerCoilRecipe("016", <extrabotany:material:1>, 3600.0f, "奥利哈刚线圈", 16.0f);
registerCoilRecipe("017", <contenttweaker:ender_ingot>, 2400.0f, "末地合金线圈", 17.0f);
registerCoilRecipe("018", <contenttweaker:abyssal_ingot>, 2700.0f, "深渊金属线圈", 18.0f);
registerCoilRecipe("019", <twilightforest:fiery_ingot>, 1400.0f, "炽铁线圈", 19.0f);
registerCoilRecipe("020", <stlpigmod:tiger_ingot>, 5000.0f, "老虎合金线圈", 20.0f);
registerCoilRecipe("021", <thermalfoundation:material:165>, 950.0f, "信素线圈", 21.0f);
registerCoilRecipe("022", <thermalfoundation:material:167>, 1200.0f, "末影线圈", 22.0f);
registerCoilRecipe("023", <enderio:item_alloy_endergy_ingot:2>, 1750.0f, "旋律合金线圈", 23.0f);
registerCoilRecipe("024", <contenttweaker:time_ingot>, 13500.0f, "时空线圈", 24.0f);
registerCoilRecipe("025", <contenttweaker:earth_metal>, 5200.0f, "大地金属线圈", 25.0f);
registerCoilRecipe("026", <mets:niobium_titanium_ingot>, 1550.0f, "铌钛合金线圈", 26.0f);
registerCoilRecipe("027", <stlpigmod:rit_alloy>, 5500.0f, "钌铱钛合金线圈", 27.0f);
registerCoilRecipe("028", <stlpigmod:br_alloy>, 5700.0f, "钯铑合金线圈", 28.0f);
registerCoilRecipe("029", <contenttweaker:rainbow_metal>, 6750.0f, "彩虹铁线圈", 29.0f);
registerCoilRecipe("030", <contenttweaker:au_alloy>, 2250.0f, "极光铁线圈", 30.0f);
registerCoilRecipe("031", <contenttweaker:zero_metal>, 14500.0f, "零点金属线圈", 31.0f);
registerCoilRecipe("032", <contenttweaker:super_stone>, 5250.0f, "超压缩石线圈", 32.0f);
registerCoilRecipe("033", <stlpigmod:zero_ele_ingot>, 10250.0f, "零素线圈", 33.0f);
registerCoilRecipe("034", <stlpigmod:doublelunar_metal_ingot>, 20000.0f, "双月合金线圈", 34.0f);
registerCoilRecipe("035", <stlpigmod:ebbtide_ingot>, 22500.0f, "退潮钢线圈", 35.0f);
registerCoilRecipe("036", <contenttweaker:selenadium>, 32500.0f, "月神金属线圈", 36.0f);
registerCoilRecipe("037", <enderio:item_alloy_ingot:8>, 1500.0f, "末地钢线圈", 37.0f);
registerCoilRecipe("038", <botania:manaresource:4>, 1850.0f, "泰拉钢线圈", 38.0f);
registerCoilRecipe("039", <botania:manaresource:14>, 2800.0f, "盖亚之魂线圈", 39.0f);
registerCoilRecipe("040", <thaumcraft:ingot>, 1000.0f, "神秘铁线圈", 40.0f);
registerCoilRecipe("041", <thaumcraft:ingot:1>, 2000.0f, "虚空金属线圈", 41.0f);
registerCoilRecipe("042", <thaumkraftu:shadow_ingot>, 2650.0f, "暗影线圈", 42.0f);
registerCoilRecipe("043", <thaumadditions:mithrillium_ingot>, 3500.0f, "秘银线圈", 43.0f);
registerCoilRecipe("044", <thaumadditions:adaminite_ingot>, 4350.0f, "精金线圈", 44.0f);
registerCoilRecipe("045", <thaumadditions:mithminite_ingot>, 6800.0f, "秘金线圈", 45.0f);
registerCoilRecipe("046", <theaurorian:auroriansteel>, 3500.0f, "极光钢线圈", 46.0f);
registerCoilRecipe("047", <contenttweaker:wyvern_metal>, 2900.0f, "飞龙线圈", 47.0f);
registerCoilRecipe("048", <contenttweaker:draconic_metal>, 5750.0f, "神龙线圈", 48.0f);
registerCoilRecipe("049", <contenttweaker:chaotic_metal>, 8000.0f, "混沌线圈", 49.0f);
registerCoilRecipe("050", <contenttweaker:primal_metal>, 4000.0f, "元金线圈", 50.0f);
registerCoilRecipe("051", <contenttweaker:memories_ingot>, 5350.0f, "记忆线圈", 51.0f);
registerCoilRecipe("052", <ichoriumkit:resourcekami:3>, 5100.0f, "灵宝线圈", 52.0f);
registerCoilRecipe("053", <extrautils2:ingredients:17>, 925.0f, "恶魔灌注铁线圈", 53.0f);
registerCoilRecipe("054", <extrautils2:unstableingots>, 850.0f, "不稳定金属线圈", 54.0f);
registerCoilRecipe("055", <contenttweaker:uu_metal>, 3200.0f, "UU金属线圈", 55.0f);
registerCoilRecipe("056", <contenttweaker:origin_ingot>, 24800.0f, "始源线圈", 56.0f);
registerCoilRecipe("057", <stellarlightresurrection:bedrockium_ingot>, 2850.0f, "基岩线圈", 57.0f);
registerCoilRecipe("058", <contenttweaker:stainless_steel>, 2300.0f, "不锈钢线圈", 58.0f);
registerCoilRecipe("059", <contenttweaker:prismarine_steel>, 7700.0f, "海晶钢线圈", 59.0f);
registerCoilRecipe("060", <stlpigmod:marrow_steel>, 10200.0f, "骨髓钢线圈", 60.0f);
registerCoilRecipe("061", <stlpigmod:hyper_pressure_blazing_rock>, 11500.0f, "超压炽岩线圈", 61.0f);
registerCoilRecipe("062", <stlpigmod:duke_alloy>, 16400.0f, "公爵合金线圈", 62.0f);
registerCoilRecipe("063", <stlpigmod:hyper_crystallized_alloy>, 17250.0f, "超晶化合金线圈", 63.0f);
registerCoilRecipe("064", <stlpigmod:mixed_crystal>, 16200.0f, "混合晶线圈", 64.0f);
registerCoilRecipe("065", <stlpigmod:dual_dimension_gold>, 18900.0f, "双维金线圈", 65.0f);
registerCoilRecipe("066", <stlpigmod:toxic_pattern_gold>, 20150.0f, "毒纹金线圈", 66.0f);
registerCoilRecipe("067", <stlpigmod:ethereal_lunar_ingot>, 19250.0f, "虚化月线圈", 67.0f);
registerCoilRecipe("068", <stlpigmod:ghost_aluminum>, 22800.0f, "幽魂铝线圈", 68.0f);
registerCoilRecipe("069", <contenttweaker:bedrock_magnetic_shaft_ingot>, 7200.0f, "基岩磁轴线圈", 69.0f);
registerCoilRecipe("070", <contenttweaker:hyper_transit_metal_ingot>, 8750.0f, "超穿越合金线圈", 70.0f);
registerCoilRecipe("071", <stlpigmod:burial_alloy>, 11200.0f, "埋葬合金线圈", 71.0f);
registerCoilRecipe("072", <stlpigmod:celestial_ruthenium>, 13200.0f, "飞升钌线圈", 72.0f);
registerCoilRecipe("073", <stlpigmod:mercury_dew_ingot>, 12400.0f, "水银露线圈", 73.0f);
registerCoilRecipe("074", <stlpigmod:blast_silver>, 13050.0f, "爆破银线圈", 74.0f);
registerCoilRecipe("075", <stlpigmod:dual_realm_wood>, 13650.0f, "双界木线圈", 75.0f);
registerCoilRecipe("076", <stlpigmod:sweetener_crystal_ingot>, 15500.0f, "甜蜜素晶体线圈", 76.0f);
registerCoilRecipe("077", <stlpigmod:tentacle_copper>, 18200.0f, "触手铜线圈", 77.0f);
registerCoilRecipe("078", <stlpigmod:flourish_scandium>, 18450.0f, "繁花钪线圈", 78.0f);
registerCoilRecipe("079", <stlpigmod:spore_carbon>, 16500.0f, "孢子碳线圈", 79.0f);
registerCoilRecipe("080", <stlpigmod:coral_condensed_stone>, 20600.0f, "珊瑚凝聚石线圈", 80.0f);
registerCoilRecipe("081", <stlpigmod:rune_aggregate_ingot>, 23200.0f, "符文聚合线圈", 81.0f);
registerCoilRecipe("082", <stlpigmod:melting_spirit>, 22000.0f, "融化灵线圈", 82.0f);
registerCoilRecipe("083", <stlpigmod:displaced_particle_ingot>, 24250.0f, "错位粒子线圈", 83.0f);
registerCoilRecipe("084", <stlpigmod:holy_ingot>, 25100.0f, "神圣线圈", 84.0f);
registerCoilRecipe("085", <contenttweaker:titanium_platinum_vanadium_alloy_ingot>, 3950.0f, "钛铂钒线圈", 85.0f);
registerCoilRecipe("086", <contenttweaker:high_speed_steel_ingot>, 4600.0f, "高速钢线圈", 86.0f);
registerCoilRecipe("087", <stlpigmod:shirabon_ingot>, 16600.0f, "调律源金线圈", 87.0f);
registerCoilRecipe("088", <stlpigmod:hypogen_ingot>, 12900.0f, "海珀珍线圈", 88.0f);
registerCoilRecipe("089", <stlpigmod:cosmic_ingot>, 16250.0f, "寰宇线圈", 89.0f);
registerCoilRecipe("090", <contenttweaker:magnetohydrodynamically_constrained_starmatter_ingot>, 17900.0f, "磁约束恒星物质线圈", 90.0f);
registerCoilRecipe("091", <contenttweaker:crystal_blue_carbon_nano_lanthanum_alloy>, 7450.0f, "蓝晶碳纳米镧合金线圈", 91.0f);
registerCoilRecipe("092", <contenttweaker:enriched_silicate_naquadah_alloy>, 8350.0f, "富集硅岩线圈", 92.0f);
registerCoilRecipe("093", <stlpigmod:aluminum_honeycomb_ingot>, 7000.0f, "铝蜂窝线圈", 93.0f);
registerCoilRecipe("094", <contenttweaker:timekeeping_metal>, 7600.0f, "计时金属线圈", 94.0f);
registerCoilRecipe("095", <stlpigmod:blackhole_alloy_ingot>, 15700.0f, "黑洞合金线圈", 95.0f);
registerCoilRecipe("096", <contenttweaker:dark_matter_ingot>, 3150.0f, "暗物质线圈", 96.0f);
registerCoilRecipe("097", <contenttweaker:red_matter_ingot>, 5800.0f, "红物质线圈", 97.0f);
registerCoilRecipe("098", <contenttweaker:end_constrained_nebulium_ingot>, 25700.0f, "终焉约束星云素线圈", 98.0f);
registerCoilRecipe("099", <contenttweaker:anti_entity_dark_energy_ingot>, 26800.0f, "反实体暗能量金属线圈", 99.0f);
registerCoilRecipe("100", <stlpigmod:purepower_matter_ingot>, 27950.0f, "纯力物质线圈", 100.0f);
registerCoilRecipe("101", <stlpigmod:iridescent_alloy_ingot>, 29200.0f, "虹彩合金线圈", 101.0f);
// ===================== 外置燃料 ====================

//
function registerHotRecipe(recipeIdSuffix as string, HotFluid as ILiquidStack, FluidTemp as float, FluidName as string) {
    RecipeBuilder.newBuilder("bettereiofluidheat_" + recipeIdSuffix, "bettereio",200)
    .addFluidInput(HotFluid * 500)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();

        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
        if (remainHeat >= RingTAmount ) {
            event.setFailed("温度已到线圈或煅炉上限,请重装线圈或更换煅炉！");
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("外置燃料加热中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        

        val newHeat = Math.min(remainHeat + FluidTemp, RingTAmount);
		

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    })

        .addRecipeTooltip("热源输入装置运行。")
        .addRecipeTooltip("输入" + FluidName + "提高熔炉温度" + FluidTemp + "℃")
		.setThreadName("热源输入装置")
        .build();
}

// ===================== 升温配方 ====================
registerHotRecipe("001", <liquid:lava>, 120.0f, "熔岩");
registerHotRecipe("002", <liquid:pyrotheum>, 200.0f, "烈焰之炽焱");
registerHotRecipe("003", <liquid:molten_thermoconducting_alloy>, 370.0f, "熔融导热合金");
registerHotRecipe("004", <liquid:hot_stellar_colloid>, 410.0f, "热星能胶体");
registerHotRecipe("005", <liquid:plasma>, 1000.0f, "等离子体");
registerHotRecipe("006", <liquid:sun_out_liquids>, 3000.0f, "恒星光球层流体");
registerHotRecipe("007", <liquid:sun_liquids>, 4250.0f, "恒星色球层流体");
registerHotRecipe("008", <liquid:siriusb_lava_fluid>, 5000.0f, "天狼星熔岩");
registerHotRecipe("009", <liquid:eternity>, 6400.0f, "永恒");
registerHotRecipe("010", <liquid:structure_fluid>, 12000.0f, "结构");

// ===================== 熔炼配方 ====================
function registerForgeRecipe(threadId as string) {
    // 直接使用传入的字符串作为线程标识，无任何限制/转换
    val threadDisplayName = "熔炼线程 #" + threadId; 
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("bettereio", HotNumThread); 

    //
    RecipeBuilder.newBuilder("bettereio_1_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<enderio:item_alloy_endergy_ingot:5>*1)		
    .addItemInput(<minecraft:ender_eye>*2)		
    .addItemInput(<contenttweaker:stellarium_dust>*1)		
    .addItemOutput(<enderio:item_alloy_endergy_ingot:6>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();
		
    //
    RecipeBuilder.newBuilder("bettereio_2_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<enderio:item_alloy_endergy_ingot:6>*1)		
    .addItemInput(<enderio:item_material:36>*1)		
    .addItemInput(<ore:ingotPlatinum>*1)		
    .addItemOutput(<enderio:item_alloy_endergy_ingot:1>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();		
		
    //
    RecipeBuilder.newBuilder("bettereio_3_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<ore:gravel>*1)		
    .addItemInput(<minecraft:clay_ball>*1)		
    .addItemInput(<ore:cobblestone>*1)		
    .addItemOutput(<enderio:item_alloy_endergy_ingot>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();		
		
    //
    RecipeBuilder.newBuilder("bettereio_4_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<minecraft:redstone>*1)		
    .addItemInput(<ore:ingotSilver>*1)		
    .addItemInput(<minecraft:glowstone_dust>*1)		
    .addItemOutput(<enderio:item_alloy_endergy_ingot:5>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();	
		
    //
    RecipeBuilder.newBuilder("bettereio_5_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<enderio:item_material:36>*1)		
    .addItemInput(<industrialforegoing:pink_slime_ingot>*1)		
    .addItemOutput(<enderio:item_alloy_endergy_ingot:4>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();	
		
		
    //
    RecipeBuilder.newBuilder("bettereio_6_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<enderio:block_dark_iron_bars>*1)		
    .addItemInput(<minecraft:clay_ball>*1)		
    .addItemInput(<minecraft:string>*4)		
    .addItemOutput(<enderio:item_dark_steel_upgrade>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();	
		
    //
    RecipeBuilder.newBuilder("bettereio_7_1_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<ore:dustBedrock>*1)		
    .addItemInput(<ore:dustCoal>*1)		
    .addItemOutput(<enderio:item_material:75>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();	
		
    //
    RecipeBuilder.newBuilder("bettereio_7_2_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<ore:dustBedrock>*1)		
    .addItemInput(<ore:dustCharcoal>*1)		
    .addItemOutput(<enderio:item_material:75>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();			

    //
    RecipeBuilder.newBuilder("bettereio_8_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<minecraft:netherbrick>*1)		
    .addItemInput(<minecraft:nether_wart>*4)		
    .addItemInput(<minecraft:clay_ball>*6)		
    .addItemOutput(<enderio:item_material:72>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();		
		
    //
    RecipeBuilder.newBuilder("bettereio_9_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<ore:nuggetEnderpearl>*9)		
    .addItemOutput(<minecraft:ender_pearl>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();		
		
    //
    RecipeBuilder.newBuilder("bettereio_10_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<ore:dustGlowstone>*1)		
    .addItemInput(<minecraft:clay_ball>*1)	
    .addItemOutput(<enderio:item_material:76>*2)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();		
		
    //
    RecipeBuilder.newBuilder("bettereio_11_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<minecraft:soul_sand>*1)		
    .addItemInput(<minecraft:gold_ingot>*1)	
    .addItemOutput(<enderio:item_alloy_ingot:7>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();
		
    //
    RecipeBuilder.newBuilder("bettereio_12_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<ore:ingotLead>*1)		
    .addItemInput(<minecraft:iron_ingot>*1)	
    .addItemInput(<minecraft:gold_ingot>*1)	
    .addItemOutput(<nuclearcraft:ingot:7>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();
		
    //
    RecipeBuilder.newBuilder("bettereio_13_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<minecraft:ender_pearl>*1)		
    .addItemInput(<minecraft:iron_ingot>*1)	
    .addItemOutput(<enderio:item_alloy_ingot:5>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();
		
    //
    RecipeBuilder.newBuilder("bettereio_14_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<minecraft:redstone>*1)		
    .addItemInput(<minecraft:iron_ingot>*1)	
    .addItemOutput(<enderio:item_alloy_ingot:4>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();		
		
    //
    RecipeBuilder.newBuilder("bettereio_15_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<minecraft:redstone>*1)		
    .addItemInput(<ore:itemSilicon>*1)		
    .addItemOutput(<enderio:item_alloy_ingot:3>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();
		
    //
    RecipeBuilder.newBuilder("bettereio_16_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<enderio:item_alloy_ingot:1>*1)		
    .addItemInput(<minecraft:ender_pearl>*1)		
    .addItemOutput(<enderio:item_alloy_ingot:2>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();
		
    //
    RecipeBuilder.newBuilder("bettereio_17_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<minecraft:redstone>*1)		
    .addItemInput(<minecraft:gold_ingot>*1)		
    .addItemInput(<minecraft:glowstone_dust>*1)		
    .addItemOutput(<enderio:item_alloy_ingot:1>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();

    //
    RecipeBuilder.newBuilder("bettereio_18_1_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<minecraft:iron_ingot>*1)		
    .addItemInput(<ore:dustCoal>*1)		
    .addItemInput(<minecraft:obsidian>*1)		
    .addItemOutput(<enderio:item_alloy_ingot:6>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();		
		
    //
    RecipeBuilder.newBuilder("bettereio_18_2_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<ore:ingotSteel>*1)		
    .addItemInput(<minecraft:obsidian>*1)		
    .addItemOutput(<enderio:item_alloy_ingot:6>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();		
		
    //
    RecipeBuilder.newBuilder("bettereio_19_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<ore:dustLapis>*1)		
    .addItemInput(<minecraft:wool>*1)		
    .addItemInput(<ore:dustTin>*1)	
    .addItemOutput(<enderio:block_industrial_insulation>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();			
		
    //
    RecipeBuilder.newBuilder("bettereio_20_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<enderio:item_material>*1)		
    .addItemInput(<enderio:item_material:52>*1)		
    .addItemOutput(<enderio:item_material:53>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();			
		
    //
    RecipeBuilder.newBuilder("bettereio_21_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<enderio:item_material>*1)		
    .addItemInput(<enderio:item_material:51>*1)		
    .addItemOutput(<enderio:item_material:1>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();			
		
    //
    RecipeBuilder.newBuilder("bettereio_22_" + threadId, "bettereio", 2) 
    .addEnergyPerTickInput(5000)	
    .addItemInput(<enderio:item_material:66>*1)		
    .addItemInput(<enderio:item_material:67>*1)		
    .addItemOutput(<enderio:item_material:54>*1)			

        .addPreCheckHandler(function(event as RecipeCheckEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            
            val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
			
            if (remainHasRing < 1.0f) {
                event.setFailed("未安装线圈，无法升温！"); 
                return;
            }
            if (remainHeat < 3000.0f ) {
                event.setFailed("温度过低，无法熔炼！"); 
                return;
            }
			
            val MainMaxAmount = isNull(map["MainMaxAmount"]) ? 0.0f : map["MainMaxAmount"].asFloat();			
            if (MainMaxAmount - 1.0f < threadId) {
                event.setFailed("未开放当前线程，当前最大线程数：" + MainMaxAmount + "！"); 
                return;
            }
        })
        .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
            val ctrl = event.controller;
            val data = ctrl.customData;
            val map = data.asMap();
            val world = ctrl.world;
            val random = world.random;

            val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
            var newHeat = remainHeat; 

            val triggerChance = 0.15f; 
            if (random.nextFloat() <= triggerChance) { 
                val minReduce = 3.0f; 
                val maxReduce = 5.0f; 
                val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
                newHeat = Math.max(remainHeat - randomReduce, 0.0f);
                map["HeatAmount"] = newHeat;
                ctrl.customData = data;
            }
        })
        .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
            val thread = event.factoryRecipeThread;
            thread.setStatusInfo("熔炼中...");
        })
        .addRecipeTooltip("需要末地锻炉至少达到3000℃才可运行")
        .addRecipeTooltip("每次熔炼成功有15%概率降低3℃-5℃。")
        .addRecipeTooltip("熔炼会自动分配各个熔炼线程（最多128条线程）")
        .setThreadName(threadDisplayName) 
        .build();			
		
		
		
		
		
		
		
		
		
		
		
}


// ===================== 熔炼线程数 ====================
// 从0开始写写到n,总数为n+1
// ===================== 熔炼线程数 ====================
// 批量注册 熔炼线程 #0 ~ 熔炼线程 #127 （共128个线程，直接复制使用）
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
registerForgeRecipe("20");
registerForgeRecipe("21");
registerForgeRecipe("22");
registerForgeRecipe("23");
registerForgeRecipe("24");
registerForgeRecipe("25");
registerForgeRecipe("26");
registerForgeRecipe("27");
registerForgeRecipe("28");
registerForgeRecipe("29");
registerForgeRecipe("30");
registerForgeRecipe("31");
registerForgeRecipe("32");
registerForgeRecipe("33");
registerForgeRecipe("34");
registerForgeRecipe("35");
registerForgeRecipe("36");
registerForgeRecipe("37");
registerForgeRecipe("38");
registerForgeRecipe("39");
registerForgeRecipe("40");
registerForgeRecipe("41");
registerForgeRecipe("42");
registerForgeRecipe("43");
registerForgeRecipe("44");
registerForgeRecipe("45");
registerForgeRecipe("46");
registerForgeRecipe("47");
registerForgeRecipe("48");
registerForgeRecipe("49");
registerForgeRecipe("50");
registerForgeRecipe("51");
registerForgeRecipe("52");
registerForgeRecipe("53");
registerForgeRecipe("54");
registerForgeRecipe("55");
registerForgeRecipe("56");
registerForgeRecipe("57");
registerForgeRecipe("58");
registerForgeRecipe("59");
registerForgeRecipe("60");
registerForgeRecipe("61");
registerForgeRecipe("62");
registerForgeRecipe("63");
registerForgeRecipe("64");
registerForgeRecipe("65");
registerForgeRecipe("66");
registerForgeRecipe("67");
registerForgeRecipe("68");
registerForgeRecipe("69");
registerForgeRecipe("70");
registerForgeRecipe("71");
registerForgeRecipe("72");
registerForgeRecipe("73");
registerForgeRecipe("74");
registerForgeRecipe("75");
registerForgeRecipe("76");
registerForgeRecipe("77");
registerForgeRecipe("78");
registerForgeRecipe("79");
registerForgeRecipe("80");
registerForgeRecipe("81");
registerForgeRecipe("82");
registerForgeRecipe("83");
registerForgeRecipe("84");
registerForgeRecipe("85");
registerForgeRecipe("86");
registerForgeRecipe("87");
registerForgeRecipe("88");
registerForgeRecipe("89");
registerForgeRecipe("90");
registerForgeRecipe("91");
registerForgeRecipe("92");
registerForgeRecipe("93");
registerForgeRecipe("94");
registerForgeRecipe("95");
registerForgeRecipe("96");
registerForgeRecipe("97");
registerForgeRecipe("98");
registerForgeRecipe("99");
registerForgeRecipe("100");
registerForgeRecipe("101");
registerForgeRecipe("102");
registerForgeRecipe("103");
registerForgeRecipe("104");
registerForgeRecipe("105");
registerForgeRecipe("106");
registerForgeRecipe("107");
registerForgeRecipe("108");
registerForgeRecipe("109");
registerForgeRecipe("110");
registerForgeRecipe("111");
registerForgeRecipe("112");
registerForgeRecipe("113");
registerForgeRecipe("114");
registerForgeRecipe("115");
registerForgeRecipe("116");
registerForgeRecipe("117");
registerForgeRecipe("118");
registerForgeRecipe("119");
registerForgeRecipe("120");
registerForgeRecipe("121");
registerForgeRecipe("122");
registerForgeRecipe("123");
registerForgeRecipe("124");
registerForgeRecipe("125");
registerForgeRecipe("126");
registerForgeRecipe("127");