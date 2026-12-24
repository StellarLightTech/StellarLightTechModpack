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
MachineModifier.setMaxThreads("end",0);


//
val RingInputThreadName = "线圈装配器";
val RingInputThread = FactoryRecipeThread.createCoreThread(RingInputThreadName);
MachineModifier.addCoreThread("end", RingInputThread);

//
val RingOutputThreadName = "线圈拆除器";
val RingOutputThread = FactoryRecipeThread.createCoreThread(RingOutputThreadName);
MachineModifier.addCoreThread("end", RingOutputThread);

//
val DimCraftingXThreadName = "末地响应装置";
val DimCraftingXThread = FactoryRecipeThread.createCoreThread(DimCraftingXThreadName);
MachineModifier.addCoreThread("end", DimCraftingXThread);

//
val DimCraftingThreadName = "末地传送装置";
val DimCraftingThread = FactoryRecipeThread.createCoreThread(DimCraftingThreadName);
MachineModifier.addCoreThread("end", DimCraftingThread);

//
val DimCraftingYThreadName = "末地素提取装置";
val DimCraftingYThread = FactoryRecipeThread.createCoreThread(DimCraftingYThreadName);
MachineModifier.addCoreThread("end", DimCraftingYThread);



MMEvents.onControllerGUIRender("end", function(event as ControllerGUIRenderEvent) {
    val ctrl = event.controller;
    val map = ctrl.customData.asMap();
    val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
    val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
    val Tech = isNull(map["TechAmount"]) ? 0.0f : map["TechAmount"].asFloat();
	
    val trueMaxTempAmount = Math.min(RingTAmount, 2000.0f);

    val coilName = isNull(map["coilName"]) ? "无" : map["coilName"].asString();

    var info as string[] = [
        "§e<♦><♦><♦> 电力末地传送门 <♦><♦><♦>",
        "§f安装线圈后才可进行打开末地协议操作",
        "§f线圈耐热对应维度撕裂指定温度",
        "§9安装状态：§b" + remainHasRing + "§3(1.0代表已安装线圈)",
        "§9协议状态：§b" + Tech + "§3(0.0代表未打开协议，1.0代表已打开协议)",
        "§9已装线圈：§b" + coilName + "§3（" + RingTAmount + "§3℃）",
    ];

    if (remainHasRing < 1.0f) { 
        info += "§c 当前未安装线圈！";
    } 

    event.extraInfo = info;
});
		
//
function registerCoilRecipe(recipeIdSuffix as string, coilItem as IItemStack, coilTemp as float, coilName as string, coilID as float) {
		
		
    RecipeBuilder.newBuilder("endring_" + recipeIdSuffix, "end",100)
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
		
		
    RecipeBuilder.newBuilder("endring_Out_" + recipeIdSuffix, "end",100)
        .addItemInput(<contenttweaker:coil_out> * 1)
        .addItemOutput(coilItem * 16)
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

//打开协议
RecipeBuilder.newBuilder("end_tear_open", "end", 500) 
    .addEnergyPerTickInput(5000) 
    .addItemInput(<minecraft:ender_eye> * 12)
    .addFluidInput(<liquid:water> * 2000)
    .addFluidInput(<liquid:astralsorcery.liquidstarlight> * 2000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法启动传送协议！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 1000.0f) {
            event.setFailed("线圈耐热不足（当前线圈最大耐热温度：" + RingTAmount + "℃，额定：1000℃）！");
            return;
        }

        val remainHasTech = isNull(map["HasTechAmount"]) ? 0.0f : map["HasTechAmount"].asFloat();

        if (remainHasTech > 0.9f) {
            event.setFailed("已打开末地协议，无法再次打开！"); 
            return;
        }
			
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val world = ctrl.world;
        val pos = ctrl.pos;
        val sjpos = pos.up(3); 


        val data = ctrl.customData;
		val map = data.asMap();
		
        val Tech = isNull(map["TechAmount"]) ? 0.0f : map["TechAmount"].asFloat();
        val remainHasTech = isNull(map["HasTechAmount"]) ? 0.0f : map["HasTechAmount"].asFloat();
		            
        map["TechAmount"] = 1.0f;
		map["HasTechAmount"] = 1.0f;
        ctrl.customData = data; 
        
        Sync.addSyncTask(function(){
            if (!world.remote) {
                world.setBlockState(<blockstate:minecraft:air>, sjpos);
            }
        });
    })
    .setThreadName("末地响应装置") 
    .addRecipeTooltip("末地响应装置运行")
    .addRecipeTooltip("打开末地传送协议")
    .addRecipeTooltip("打开末地传送协议会产生高温（线圈耐热需至少达到1000℃）")
    .build();
	
//去末地
RecipeBuilder.newBuilder("end_tear_time", "end", 600) 
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法启动传送协议！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 1000.0f) {
            event.setFailed("线圈耐热不足（当前线圈最大耐热温度：" + RingTAmount + "℃，额定：1000℃）！");
            return;
        }
		
        val Tech = isNull(map["TechAmount"]) ? 0.0f : map["TechAmount"].asFloat();
        if (Tech < 1.0f) {
            event.setFailed("未开启末地协议！");
            return;
        }
		

    })
    .addFactoryStartHandler(function (event as FactoryRecipeStartEvent) {
        val ctrl = event.controller;
        val world = ctrl.world;
        val pos = ctrl.pos;
        val sjpos = pos.up(3); 
        
        Sync.addSyncTask(function(){
            if (!world.remote) {
                world.setBlockState(<blockstate:minecraft:end_portal>, sjpos); 
            }
        });
    })
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val world = ctrl.world;
        val pos = ctrl.pos;
        val sjpos = pos.up(3); 
        
        Sync.addSyncTask(function(){
            if (!world.remote) {
                world.setBlockState(<blockstate:minecraft:air>, sjpos);
            }
        });
    })
    .setThreadName("末地传送装置") 
    .addRecipeTooltip("末地传送装置运行")
    .addRecipeTooltip("打开末地传送门前往末地维度")
    .addRecipeTooltip("每个周期会打开传送门后关闭传送门")
    .build();

//末地素
RecipeBuilder.newBuilder("end_tear_output", "end", 5) 
    .addEnergyPerTickInput(5000) 
    .addFluidOutput(<liquid:end_element> * 5000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法提取末地素！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < 1000.0f) {
            event.setFailed("线圈耐热不足（当前线圈最大耐热温度：" + RingTAmount + "℃，额定：1000℃）！");
            return;
        }

        val remainHasTech = isNull(map["HasTechAmount"]) ? 0.0f : map["HasTechAmount"].asFloat();

        if (remainHasTech < 1.0f) {
            event.setFailed("未打开末地协议，无法提取末地素！"); 
            return;
        }
			
    })
    .setThreadName("末地素提取装置") 
    .addRecipeTooltip("末地素提取装置运行")
    .addRecipeTooltip("需要打开末地传送协议才可工作")
    .build();

