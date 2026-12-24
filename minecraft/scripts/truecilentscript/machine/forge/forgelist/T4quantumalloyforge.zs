#priority 5501
#loader crafttweaker reloadable

import mods.modularmachinery.MachineModifier;
import mods.modularmachinery.MMEvents;
import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.MachineTickEvent;
import mods.modularmachinery.RecipeStartEvent;
import mods.modularmachinery.RecipeThread;
import mods.modularmachinery.RecipePrimer;
import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.IMachineController;
import mods.modularmachinery.RecipeCheckEvent;
import mods.modularmachinery.RecipeTickEvent;
import mods.modularmachinery.RecipeEvent;
import mods.modularmachinery.FactoryRecipeThread;
import mods.modularmachinery.MachineStructureUpdateEvent;
import crafttweaker.block.IBlock;

import crafttweaker.item.IItemStack;
import crafttweaker.util.Math;
import crafttweaker.world.IBlockPos;
import crafttweaker.event.BlockBreakEvent;
import mods.modularmachinery.SmartInterfaceType;
import mods.modularmachinery.RecipeModifier;
import crafttweaker.item.IIngredient;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.modularmachinery.RecipeFinishEvent;
import crafttweaker.world.IFacing;
import mods.modularmachinery.Sync;
import mods.modularmachinery.MachineController;
import crafttweaker.liquid.ILiquidStack;

import crafttweaker.data.IData;
import mods.zenutils.DataUpdateOperation.MERGE;
import mods.modularmachinery.FactoryRecipeTickEvent;
import mods.modularmachinery.FactoryRecipeFinishEvent;
import mods.modularmachinery.FactoryRecipeStartEvent;

//
MachineModifier.setMaxThreads("quantumalloyforge",0);

//
val RingInputThreadName = "线圈装配器";
val RingInputThread = FactoryRecipeThread.createCoreThread(RingInputThreadName);
MachineModifier.addCoreThread("quantumalloyforge", RingInputThread);

//
val RingOutputThreadName = "线圈拆除器";
val RingOutputThread = FactoryRecipeThread.createCoreThread(RingOutputThreadName);
MachineModifier.addCoreThread("quantumalloyforge", RingOutputThread);

//
val HeatInputThreadName = "升温装置";
val HeatInputThread = FactoryRecipeThread.createCoreThread(HeatInputThreadName);
MachineModifier.addCoreThread("quantumalloyforge", HeatInputThread);

//
val ExtraHeatInputThreadName = "热源输入装置";
val ExtraHeatInputThread = FactoryRecipeThread.createCoreThread(ExtraHeatInputThreadName);
MachineModifier.addCoreThread("quantumalloyforge", ExtraHeatInputThread);

//
val QuantumInputThreadName = "量子展开装置";
val QuantumInputThread = FactoryRecipeThread.createCoreThread(QuantumInputThreadName);
MachineModifier.addCoreThread("quantumalloyforge", QuantumInputThread);

//线程
registerForgeRecipe("0",0.0f);
registerForgeRecipe("1",1.0f);


function registerForgeRecipe(threadId as string, Need as float) {
    val threadDisplayName = "高温锻造 #" + threadId; 
    val HotNumThreadName = threadDisplayName;
    val HotNumThread = FactoryRecipeThread.createCoreThread(HotNumThreadName);
    MachineModifier.addCoreThread("quantumalloyforge", HotNumThread); 
}

MMEvents.onControllerGUIRender("quantumalloyforge", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
    val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
    val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();

    // 修复1：直接计算True上限，不用绕map赋值（避免读取旧值）
    val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);

    // 修复2：线圈名称读取小写coilName（和配方赋值一致）
    val coilName = isNull(map["coilName"]) ? "无" : map["coilName"].asString();

    val TrueTNum = 1.0f;
    var info as string[] = [
        "§7<♦><♦><♦> 量子精密锻炉 <♦><♦><♦>",
        "§f安装线圈后才可进行熔炼操作",
        "§f熔炼需要达到指定温度",
        "§9高炉耐热：§b8800.0℃§9丨额外线程：§b" + TrueTNum,
        "§9安装状态：§b" + remainHasRing + "§3(1.0代表已安装线圈)",
        "§9最高温度：§b" + trueMaxTempAmount + "§3/8800.0℃", // 直接用计算后的True上限
        "§9已装线圈：§b" + coilName + "§3（" + RingTAmount + "§3℃）",
        "§9当前温度：§b" + remainHeat + "§3℃/" + trueMaxTempAmount + "℃" // 补全单位，更规范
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
function registerCoilRecipe(recipeIdSuffix as string, coilItem as IItemStack, coilTemp as float, coilName as string, coilID as float) {
		
		
    RecipeBuilder.newBuilder("quantumalloyforgering_" + recipeIdSuffix, "quantumalloyforge",100)
        .addItemInput(coilItem * 64)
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
		
		
    RecipeBuilder.newBuilder("quantumalloyforgering_Out_" + recipeIdSuffix, "quantumalloyforge",100)
        .addItemInput(<contenttweaker:coil_out> * 1)
        .addItemOutput(coilItem * 64)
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

// 
RecipeBuilder.newBuilder("quantumalloyforgeheat", "quantumalloyforge",10)
    .addEnergyPerTickInput(150000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);

        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
        if (remainHeat >= trueMaxTempAmount ) {
            event.setFailed("温度已到线圈或煅炉上限,请重装线圈或更换煅炉！");
            return;
        }

    })

    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("加热中...");
	})
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        // 新增：补全控制器和map上下文
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        

        val newHeat = Math.min(remainHeat + 3.0f, trueMaxTempAmount);
		

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    })
	
    .addRecipeTooltip("升温装置运行。")
    .addRecipeTooltip("通过电力加热提升高炉温度3℃。")
    .setThreadName(HeatInputThreadName)
    .build();
	
// ===================== 外置燃料 ====================

//
function registerHotRecipe(recipeIdSuffix as string, HotFluid as ILiquidStack, FluidTemp as float, FluidName as string) {
    RecipeBuilder.newBuilder("quantumalloyfluidheat_" + recipeIdSuffix, "quantumalloyforge",200)
    .addFluidInput(HotFluid * 1000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
        // 
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);

        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }
		
        if (remainHeat >= trueMaxTempAmount ) {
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
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        

        val newHeat = Math.min(remainHeat + FluidTemp, trueMaxTempAmount);
		

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    })

        .addRecipeTooltip("热源输入装置运行。")
        .addRecipeTooltip("输入" + FluidName + "提高锻炉温度" + FluidTemp + "℃")
		.setThreadName("热源输入装置")
        .build();
}

// ===================== 升温配方 ====================
registerHotRecipe("001", <liquid:lava>, 120.0f, "熔岩");
registerHotRecipe("002", <liquid:pyrotheum>, 200.0f, "烈焰之炽焱");
registerHotRecipe("003", <liquid:molten_thermoconducting_alloy>, 370.0f, "熔融导热合金");
registerHotRecipe("004", <liquid:hot_stellar_colloid>, 410.0f, "热星能胶体");
registerHotRecipe("005", <liquid:plasma>, 1000.0f, "等离子体");
// ===================== 量子展开 ====================
RecipeBuilder.newBuilder("quantumalloy_tear", "quantumalloyforge", 200) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);
		
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法展开量子装置！"); 
            return;
        }

    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
   		val world = ctrl.world;
   		val pos = ctrl.pos;
   		val sjpos = pos.up(10); 
		
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);
		 
		  Sync.addSyncTask(function(){
      		    world.setBlockState(<blockstate:stellarlightresurrection:reactor_core:type=quantum>,{BCManagedData: {reactorState: 6 as byte, reactableFuel: 180000.0,explosionCountdown:2147483647,temperature:500.0,maxSaturation:0,maxShieldCharge: 0}},sjpos);
   		 });  

        if (remainHeat < trueMaxTempAmount) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;
	    var newHeat = remainHeat; 
			
		val triggerChance = 0.5f; 
		
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 60.0f; 
        val maxReduce = 135.0f; 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);
		
        newHeat = Math.min(remainHeat + randomReduce, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }		 
		
		}	 
	})
    .setThreadName("量子展开装置") 
    .addRecipeTooltip("量子展开装置运行")
    .addRecipeTooltip("投入线圈后量子精密锻炉会自动展开量子矩阵")
    .addRecipeTooltip("并且定期重置量子矩阵")
    .addRecipeTooltip("每次重置量子矩阵时有50%概率提高60℃-135℃。")
    .build();
	
// ===================== 熔炉函数 ====================
function registerForge(recipeId as string, inputs as IIngredient[], outputs as IIngredient[], needTemp as float) {
RecipeBuilder.newBuilder("quantumalloyforge" + recipeId + "_" + "0", "quantumalloyforge",4)
    .addEnergyPerTickInput(27450000)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);

        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = 0.1f; 
    if (random.nextFloat() <= triggerChance) { 

        newHeat = Math.min(remainHeat + 5.0f, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val triggerChance = 0.35f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f; 
        val maxReduce = 20.0f; 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("加热中...");
	})
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有35%概率降低2℃-20℃。")
	.addRecipeTooltip("锻造开始时有10%概率触发量子熔炼补偿提高5℃。")
    .setThreadName("高温锻造 #0") 
    .build();
	
RecipeBuilder.newBuilder("quantumalloyforge" + recipeId + "_" + "1", "quantumalloyforge",4)
    .addEnergyPerTickInput(27450000)
        .addItemInputs(inputs)       
        .addItemOutputs(outputs)  
    .addPreCheckHandler(function(event as RecipeCheckEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);

        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法升温！"); 
            return;
        }

        if (remainHeat < needTemp) {
            event.setFailed("煅炉温度不足！"); 
            return;
        }
    })
	
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        val trueMaxTempAmount = Math.min(RingTAmount, 8800.0f);
        var newHeat = remainHeat; 
		
        val triggerChance = 0.1f; 
    if (random.nextFloat() <= triggerChance) { 

        newHeat = Math.min(remainHeat + 5.0f, trueMaxTempAmount);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        val world = ctrl.world;
        val random = world.random;

        val remainHeat = isNull(map["HeatAmount"]) ? 0.0f : map["HeatAmount"].asFloat();
        var newHeat = remainHeat; 

        val triggerChance = 0.35f; 
    if (random.nextFloat() <= triggerChance) { 
        val minReduce = 2.0f; 
        val maxReduce = 20.0f; 
        val randomReduce = minReduce + random.nextFloat() * (maxReduce - minReduce);

        newHeat = Math.max(remainHeat - randomReduce, 0.0f);

        map["HeatAmount"] = newHeat;
        ctrl.customData = data;
    }})
	
    .addFactoryPostTickHandler(function(event as FactoryRecipeTickEvent) {
        val thread = event.factoryRecipeThread;
        thread.setStatusInfo("加热中...");
	})
	
    .addRecipeTooltip("高温锻造运行。")
    .addRecipeTooltip("需要至少" + needTemp + "℃以锻造。")
	.addRecipeTooltip("锻造结束有35%概率降低2℃-20℃。")
	.addRecipeTooltip("锻造开始时有10%概率触发量子熔炼补偿提高5℃。")
    .setThreadName("高温锻造 #1") 
    .build();
}

// ===================== 熔炼配方 ====================
registerForge("1",[<ore:ingotSteel>*1, <ore:itemSilicon>*1],[<enderio:item_alloy_ingot>*1],700.0f);
registerForge("2",[<nuclearcraft:ingot:6>*1, <nuclearcraft:alloy:6>*1],[<nuclearcraft:alloy:1>*1],700.0f);
registerForge("3",[<nuclearcraft:alloy:2>*1, <nuclearcraft:alloy:1>*1],[<nuclearcraft:alloy:10>*1],1200.0f);
registerForge("4",[<nuclearcraft:alloy:10>*1, <nuclearcraft:gem:5>*1, <enderio:item_alloy_ingot>*1],[<nuclearcraft:alloy:11>*1],1400.0f);
registerForge("5",[<enderio:item_alloy_ingot:6>*1, <minecraft:obsidian>*1, <minecraft:end_stone>*2],[<enderio:item_alloy_ingot:8>*1],1300.0f);
registerForge("6",[<stellarlightresurrection:ancient_debris>*1, <minecraft:gold_ingot>*24, <projecte:item.pe_fuel>*1], [<stellarlightresurrection:netherite_scrap>*1], 1600.0f);
registerForge("7",[<stellarlightresurrection:netherite_scrap>*2, <minecraft:nether_brick>*6, <ore:ingotPlatinum>*1], [<stellarlightresurrection:netherite_ingot>*1], 1600.0f);
registerForge("8",[<stellarlightresurrection:netherite_ingot>*1, <contenttweaker:ender_shard>*6, <minecraft:end_rod>*2], [<contenttweaker:ender_ingot>*1],1800.0f);
registerForge("9",[<ore:plateIron>*3, <ore:plateBronze>*3, <ic2:plate:8>*3],[<ic2:ingot>*3],1000.0f);
registerForge("10",[<enderio:item_alloy_ingot:8>*1, <minecraft:chorus_fruit_popped>*3],[<enderio:item_alloy_endergy_ingot:2>*1],1700.0f);
registerForge("11",[<ore:ingotMagnesium>*1, <ore:dustBoron>*2],[<nuclearcraft:alloy:3>*1],1000.0f);
registerForge("12", [<botania:manaresource:4>*1, <botania:manaresource:5>*4], [<botania:manaresource:14>*1], 2500.0f);
registerForge("13", [<contenttweaker:colorful_dye>*2, <thaumcraft:primordial_pearl>*1], [<contenttweaker:primal_metal>*1], 2900.0f);
registerForge("14", [<draconicevolution:wyvern_core>*1, <nuclearcraft:alloy:1>*2, <enderio:item_alloy_endergy_ingot:2>*2, <avaritia:resource:1>*1], [<contenttweaker:wyvern_metal>*1], 2500.0f);
registerForge("15", [<draconicevolution:awakened_core>*1, <enderio:item_alloy_ingot:1>*2, <nuclearcraft:alloy:10>*2, <avaritia:resource:1>*1], [<contenttweaker:draconic_metal>*1], 3800.0f);
registerForge("16", [<nuclearcraft:alloy:15>*8, <ic2:misc_resource:3>*4], [<contenttweaker:uu_metal>*1], 2300.0f);
registerForge("17", [<contenttweaker:memories>*3, <moreplates:crystal_matrix_plate>*3], [<contenttweaker:memories_ingot>*1], 4000.0f);
registerForge("18", [<ore:ingotSteel>*4, <contenttweaker:chromium_ingot>*6], [<contenttweaker:stainless_steel>*1], 2100.0f);
registerForge("19", [<aoa3:emberstone_ingot>*36, <minecraft:gold_ingot>*20, <draconicevolution:draconium_block>*4, <draconicevolution:dragon_heart>*1], [<draconicevolution:draconic_ingot>*36], 2750.0f);
registerForge("20", [<contenttweaker:au_crystal>*2, <theaurorian:aurorianiteingot>*1, <ore:ingotCerulean>*1, <ore:ingotMoonstone>*1, <theaurorian:crystal>*1, <theaurorian:umbraingot>*1, <theaurorian:crystallineingot>*1, <contenttweaker:au_alloy>*1], [<theaurorian:auroriansteel>*1], 2600.0f);
registerForge("21", [<mets:titanium_dust>*3, <ore:ingotPlatinum>*3, <contenttweaker:vanadium_dust>*1], [<contenttweaker:titanium_platinum_vanadium_alloy_ingot>*1], 3200.0f);
registerForge("22", [<contenttweaker:nidavellir_rune>*1, <contenttweaker:alfheim_rune>*1, <contenttweaker:midgard_rune>*1, <contenttweaker:helheim_rune>*1, <contenttweaker:muspelheim_rune>*1, <contenttweaker:joetunheim_rune>*1, <contenttweaker:niflheim_rune>*1, <contenttweaker:vanaheim_rune>*1, <contenttweaker:asgard_rune>*1], [<contenttweaker:earth_metal_p>*1], 4000.0f);
registerForge("23", [<thermalfoundation:material:165>*64, <contenttweaker:abyssal_ingot>*32, <draconicevolution:draconic_ingot>*20, <avaritia:resource:4>*12], [<stlpigmod:tiger_ingot>*1], 4350.0f);
registerForge("24", [<stlpigmod:tiger_ingot>*2, <contenttweaker:colorful_dye>*20, <contenttweaker:kevlar_plate>*8], [<contenttweaker:rainbow_metal>*1], 5600.0f);
registerForge("25", [<galacticraftplanets:item_basic_asteroids>*30, <thermalfoundation:material:135>*30, <stlpigmod:ruthenium_ingot>*30], [<stlpigmod:rit_alloy>*1], 4600.0f);
registerForge("26", [<stlpigmod:palladium_alloy>*2, <stlpigmod:rhodium_ingot>*30], [<stlpigmod:br_alloy>*1], 4750.0f);
registerForge("27", [<stlpigmod:tiger_ingot>*1, <avaritia:block_resource>*4, <avaritia:resource:5>*4], [<avaritia:resource:6>*1], 6000.0f);
registerForge("28", [<stellarlightresurrection:bedrockium_ingot>*4, <contenttweaker:stainless_steel>*2, <stlpigmod:tungsten_dust>*5, <contenttweaker:vanadium_dust>*2, <contenttweaker:chromium_ingot>*1, <contenttweaker:molybdenum_dust>*1], [<contenttweaker:high_speed_steel_ingot>*1], 3925.0f);
registerForge("29", [<ore:ingotAluminum>*32, <nuclearcraft:alloy:15>*8, <stlpigmod:zinc_ingot>*8, <nuclearcraft:ingot:7>*2, <galacticraftcore:basic_block_core:13>*4, <contenttweaker:abyssal_ingot>*4], [<contenttweaker:aluminum_3003_anti_rust>*1], 5475.0f);
registerForge("30", [<contenttweaker:rainbow_metal>*2, <contenttweaker:prismarine_steel>*4, <matteroverdrive:dilithium_crystal>*64], [<contenttweaker:rainbow_metal_super>*1], 7500.0f);
registerForge("31", [<bigreactors:blockcyanite>*64, <contenttweaker:lanthanum_ingot>*30, <matteroverdrive:tritanium_ingot>*48, <contenttweaker:carbon_nanotube>*6], [<contenttweaker:crystal_blue_carbon_nano_lanthanum_alloy>*1], 6800.0f);
registerForge("32", [<stellarlightresurrection:bedrockium_ingot>*24, <contenttweaker:neodymium_ingot>*52, <enderio:block_infinity:2>*1], [<contenttweaker:bedrock_magnetic_shaft_ingot>*1], 6650.0f);
registerForge("33", [<extraplanets:tier10_items:3>*64, <extraplanets:tier10_items:3>*64], [<contenttweaker:sky_metal>*1], 7400.0f);
registerForge("34", [<draconicevolution:chaotic_core>*1, <stlpigmod:tiger_ingot>*2, <contenttweaker:high_speed_steel_ingot>*2, <avaritia:resource:1>*1], [<contenttweaker:chaotic_metal>*1], 7100.0f);
registerForge("35", [<contenttweaker:super_tritanium_ingot>*30, <contenttweaker:moscovium_ingot>*64, <contenttweaker:rainbow_metal_super>*2, <contenttweaker:compressed_neutron_ingot>*2], [<contenttweaker:hyper_transit_metal_ingot>*1], 7650.0f);
registerForge("36", [<contenttweaker:naquadah_ingot>*8, <contenttweaker:super_tritanium_ingot>*3, <contenttweaker:californium_dust>*3, <ore:dustBlutonium>*2], [<contenttweaker:enriched_silicate_naquadah_alloy>*1], 7500.0f);
registerForge("37", [<avaritia:singularity>*4, <contenttweaker:high_speed_steel_block>*16, <nuclearcraft:alloy:15>*32, <aoa3:skeletal_ingot_block>*18, <contenttweaker:holmium_dust>*12, <aoa3:stranglewood_leaves>*64, <aoa3:lucalus_log>*64, <aoa3:jungle_thorns>*1], [<stlpigmod:marrow_steel>*1], 8400.0f);
registerForge("38", [<contenttweaker:enriched_silicate_naquadah_alloy>*40, <contenttweaker:tier_four_singularity>*2, <aoa3:deep_case>*64, <aoa3:charged_runium_chunk>*64, <avaritia:block_resource>*16, <aoa3:skeletal_block>*48, <aoa3:dense_rock>*1], [<stlpigmod:burial_alloy>*1], 8800.0f);
registerForge("39", [<avaritia:resource:6>*2, <stlpigmod:zero_dust_ore>*12, <avaritia:resource:5>*15, <avaritiaddons:avaritiaddons_chest:1>*1], [<stlpigmod:zero_ele_ingot>*1], 8600.0f);
registerForge("40", [<avaritia:singularity:4>*2, <minecraft:nether_star>*20, <enderio:block_alloy_endergy:2>*40, <contenttweaker:colorful_block>*32], [<enderio:item_alloy_endergy_ingot:3>*1], 8750.0f);

	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	