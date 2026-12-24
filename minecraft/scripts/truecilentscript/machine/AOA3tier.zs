#priority 5500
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


//一级维度注册函数
function registerDimA(recipeIdSuffixA as string, DimItemA as IItemStack, DimNameA as string, DimTempA as float, DimA as IBlockState) {
RecipeBuilder.newBuilder("AOA3door_tear_dim_" + recipeIdSuffixA, "AOA3door", 500) 
    .addFluidInput(<liquid:sun_out_liquids> * 50000)
    .addItemInput(DimItemA * 1)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法启动维度撕裂！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < DimTempA) {
            event.setFailed("线圈耐热不足（当前线圈最大耐热温度：" + RingTAmount + "℃，额定：" + DimTempA + "℃）！");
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
                world.setBlockState(<blockstate:minecraft:air>, sjpos); 
            }
        });
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 100.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 100.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val world = ctrl.world;
        val pos = ctrl.pos;
        val sjpos = pos.up(3); 
        
        Sync.addSyncTask(function(){
            if (!world.remote) {
                world.setBlockState(DimA, sjpos);
            }
        });
    })
    .setThreadName("维度撕裂装置") 
    .addRecipeTooltip("维度撕裂装置运行")
    .addRecipeTooltip("撕裂时空前往" + DimNameA + "维度")
    .addRecipeTooltip("撕裂维度会产生高温（线圈耐热需至少达到" + DimTempA + "℃）")
    .addRecipeTooltip("能量消耗：100.0Bio/t。")
    .build();
}

//二级维度注册函数
function registerDimB(recipeIdSuffixB as string, DimItemB as IItemStack, DimNameB as string, DimTempB as float, DimB as IBlockState) {
RecipeBuilder.newBuilder("AOA3door_tear_dim_" + recipeIdSuffixB, "AOA3door", 500) 
    .addItemInput(DimItemB * 1)
    .addFluidInput(<liquid:sun_out_liquids> * 200000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法启动维度撕裂！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < DimTempB) {
            event.setFailed("线圈耐热不足（当前线圈最大耐热温度：" + RingTAmount + "℃，额定：" + DimTempB + "℃）！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("aoa_upgrade_a")) {
            event.setFailed("缺少升级： §6表层次元撕裂芯片！");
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
                world.setBlockState(<blockstate:minecraft:air>, sjpos); 
            }
        });
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 200.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 200.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val world = ctrl.world;
        val pos = ctrl.pos;
        val sjpos = pos.up(3); 
        
        Sync.addSyncTask(function(){
            if (!world.remote) {
                world.setBlockState(DimB, sjpos);
            }
        });
    })
    .setThreadName("维度撕裂装置") 
    .addRecipeTooltip("维度撕裂装置运行")
    .addRecipeTooltip("撕裂时空前往" + DimNameB + "维度")
    .addRecipeTooltip("撕裂维度会产生高温（线圈耐热需至少达到" + DimTempB + "℃）")
    .addRecipeTooltip("能量消耗：200.0Bio/t。")
	.addRecipeTooltip("需要升级 §6表层次元撕裂芯片。")
    .build();
}

//三级维度注册函数
function registerDimC(recipeIdSuffixC as string, DimItemC as IItemStack, DimNameC as string, DimTempC as float, DimC as IBlockState) {
RecipeBuilder.newBuilder("AOA3door_tear_dim_" + recipeIdSuffixC, "AOA3door", 500) 
    .addItemInput(DimItemC * 1)
    .addFluidInput(<liquid:sun_out_liquids> * 300000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法启动维度撕裂！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < DimTempC) {
            event.setFailed("线圈耐热不足（当前线圈最大耐热温度：" + RingTAmount + "℃，额定：" + DimTempC + "℃）！");
            return;
        }

        if (!ctrl.hasMachineUpgrade("aoa_upgrade_a")) {
            event.setFailed("缺少升级： §6表层次元撕裂芯片！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("aoa_upgrade_b")) {
            event.setFailed("缺少升级： §a中层次元撕裂芯片！");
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
                world.setBlockState(<blockstate:minecraft:air>, sjpos); 
            }
        });
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 300.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 300.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val world = ctrl.world;
        val pos = ctrl.pos;
        val sjpos = pos.up(3); 
        
        Sync.addSyncTask(function(){
            if (!world.remote) {
                world.setBlockState(DimC, sjpos);
            }
        });
    })
    .setThreadName("维度撕裂装置") 
    .addRecipeTooltip("维度撕裂装置运行")
    .addRecipeTooltip("撕裂时空前往" + DimNameC + "维度")
    .addRecipeTooltip("撕裂维度会产生高温（线圈耐热需至少达到" + DimTempC + "℃）")
    .addRecipeTooltip("能量消耗：300.0Bio/t。")
	.addRecipeTooltip("需要升级 §6表层次元撕裂芯片。")
	.addRecipeTooltip("需要升级 §a中层次元撕裂芯片。")
    .build();
}

//四级维度注册函数
function registerDimD(recipeIdSuffixD as string, DimItemD as IItemStack, DimNameD as string, DimTempD as float, DimD as IBlockState) {
RecipeBuilder.newBuilder("AOA3door_tear_dim_" + recipeIdSuffixD, "AOA3door", 500) 
    .addItemInput(DimItemD * 1)
    .addFluidInput(<liquid:sun_out_liquids> * 400000)
    .addPreCheckHandler(function(event as RecipeCheckEvent) {
        val ctrl = event.controller;
        val data = ctrl.customData;
		val map = data.asMap();
        
        val remainHasMain = isNull(map["HasMainAmount"]) ? 0.0f : map["HasMainAmount"].asFloat();
        if (remainHasMain < 1.0f) {
            event.setFailed("未安装主机，无法调控！"); 
            return;
        }
		
        val remainHasRing = isNull(map["HasRingAmount"]) ? 0.0f : map["HasRingAmount"].asFloat();
        if (remainHasRing < 1.0f) {
            event.setFailed("未安装线圈，无法启动维度撕裂！"); 
            return;
        }

        val RingTAmount = isNull(map["RingTAmount"]) ? 0.0f : map["RingTAmount"].asFloat();
        if (RingTAmount < DimTempD) {
            event.setFailed("线圈耐热不足（当前线圈最大耐热温度：" + RingTAmount + "℃，额定：" + DimTempD + "℃）！");
            return;
        }

        if (!ctrl.hasMachineUpgrade("aoa_upgrade_a")) {
            event.setFailed("缺少升级： §6表层次元撕裂芯片！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("aoa_upgrade_b")) {
            event.setFailed("缺少升级： §a中层次元撕裂芯片！");
            return;
        }
		
        if (!ctrl.hasMachineUpgrade("aoa_upgrade_b")) {
            event.setFailed("缺少升级： §b底层次元撕裂芯片！");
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
                world.setBlockState(<blockstate:minecraft:air>, sjpos); 
            }
        });
    })
	
    .addFactoryPreTickHandler(function(event as FactoryRecipeTickEvent) {

        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        

		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();	
	
		if (remainBio < 400.0f) {

   		 val ctrl = event.controller;
   		 val data = ctrl.customData;
   		 val map = data.asMap();
    
	 
    	event.preventProgressing("Bio不足！"); 
	   } else {
	   
        val ctrl = event.controller;
        val data = ctrl.customData;
        val map = data.asMap();
        
		val remainBio = isNull(map["BioAmount"]) ? 0.0f : map["BioAmount"].asFloat();
        
        val newBio = Math.max(remainBio - 400.0f, 0.0f);
		
        map["BioAmount"] = newBio;
        ctrl.customData = data; 
	   
	   
	   }
    })
	
    .addFactoryFinishHandler(function(event as FactoryRecipeFinishEvent) {
        val ctrl = event.controller;
        val world = ctrl.world;
        val pos = ctrl.pos;
        val sjpos = pos.up(3); 
        
        Sync.addSyncTask(function(){
            if (!world.remote) {
                world.setBlockState(DimD, sjpos);
            }
        });
    })
    .setThreadName("维度撕裂装置") 
    .addRecipeTooltip("维度撕裂装置运行")
    .addRecipeTooltip("撕裂时空前往" + DimNameD + "维度")
    .addRecipeTooltip("撕裂维度会产生高温（线圈耐热需至少达到" + DimTempD + "℃）")
    .addRecipeTooltip("能量消耗：400.0Bio/t。")
	.addRecipeTooltip("需要升级 §6表层次元撕裂芯片。")
	.addRecipeTooltip("需要升级 §a中层次元撕裂芯片。")
	.addRecipeTooltip("需要升级 §b底层次元撕裂芯片。")
    .build();
}

// ===================== 注册维度=====================

//主线
registerDimA("111", <aoa3:precasia_realmstone>, "传说", 8500.0f, <blockstate:aoa3:precasia_portal>);
registerDimA("112", <aoa3:deeplands_realmstone>, "深层", 9200.0f, <blockstate:aoa3:deeplands_portal>);
registerDimA("113", <aoa3:haven_realmstone>, "天堂", 11000.0f, <blockstate:aoa3:haven_portal>);

//金属线
registerDimA("121", <aoa3:creeponia_realmstone>, "蠕变", 10000.0f, <blockstate:aoa3:creeponia_portal>);

//植物线
registerDimA("131", <aoa3:lelyetia_realmstone>, "赫尔维蒂", 10500.0f, <blockstate:aoa3:lelyetia_portal>);

//主线
registerDimB("211", <aoa3:abyss_realmstone>, "深渊", 16200.0f, <blockstate:aoa3:abyss_portal>);
registerDimB("212", <aoa3:candyland_realmstone>, "糖果", 13000.0f, <blockstate:aoa3:candyland_portal>);
registerDimB("213", <aoa3:crystevia_realmstone>, "晶体", 15200.0f, <blockstate:aoa3:crystevia_portal>);

//植物线
registerDimB("221", <aoa3:gardencia_realmstone>, "花园", 15900.0f, <blockstate:aoa3:gardencia_portal>);
registerDimB("222", <aoa3:mysterium_realmstone>, "秘境", 14500.0f, <blockstate:aoa3:mysterium_portal>);

//金属线
registerDimB("231", <aoa3:barathos_realmstone>, "爵士", 15400.0f, <blockstate:aoa3:barathos_portal>);
registerDimB("232", <aoa3:iromine_realmstone>, "黄金", 18000.0f, <blockstate:aoa3:iromine_portal>);

//灵异线
registerDimB("241", <aoa3:celeve_realmstone>, "玩具", 16600.0f, <blockstate:aoa3:celeve_portal>);

//主线
registerDimC("311", <aoa3:lunalus_realmstone>, "月球", 18100.0f, <blockstate:aoa3:lunalus_portal>);
registerDimC("312", <aoa3:borean_realmstone>, "暴风", 20000.0f, <blockstate:aoa3:borean_portal>);

//灵异线
registerDimC("341", <aoa3:vox_ponds_realmstone>, "未知", 19300.0f, <blockstate:aoa3:vox_ponds_portal>);
registerDimC("342", <aoa3:greckon_realmstone>, "格瑞克", 21000.0f, <blockstate:aoa3:greckon_portal>);

//神圣线
registerDimC("351", <aoa3:runandor_realmstone>, "符境", 20500.0f, <blockstate:aoa3:runandor_portal>);

//主线
registerDimD("411", <aoa3:dustopia_realmstone>, "异位", 22000.0f, <blockstate:aoa3:dustopia_portal>);

//神圣线
registerDimD("451", <aoa3:shyrelands_realmstone>, "塞尔瑞", 23200.0f, <blockstate:aoa3:shyrelands_portal>);
