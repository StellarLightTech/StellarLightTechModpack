// 星辉注释
// 用法：mods.stellarlightresurrection.note.register(标题, [文字行...], [物品条...])，物品条可省略
// 默认布局：物品条第一个物品 = 主机器（显示在第一行，标题画在其右侧），第二行起正文，剩余物品条在正文下方
// 中文一行建议不超过 17 字，最多 10 行
// 星辉注释：高能激光激发机
mods.stellarlightresurrection.note.register("高能激光激发机", [
	"运行时需按顺序通过交互/IO更换透镜",
	"玫石丨琥珀丨翡翠丨紫晶蓝丨宝石",
	"每换对一枚透镜成功率+20%",
	"五枚全部更换正确后必定输出一次配方",
	"更换透镜正确后等待一小段时间",
	"即可更换下一种透镜",
	"需要更换透镜时上方会亮起激光指示灯",
	"提前取下或更换错误透镜会清空进度",
], [
	<stellarlightresurrection:laser_excitation_unit>,
	<stellarlightresurrection:rosite_lens>,
	<stellarlightresurrection:amber_lens>,
	<stellarlightresurrection:jade_lens>,
	<stellarlightresurrection:amethyst_lens>,
	<stellarlightresurrection:sapphire_lens>
]);

// 星辉注释：大型硅岩反应堆
mods.stellarlightresurrection.note.register("大型硅岩反应堆", [
	"燃料放入输入仓后自动开始反应",
	"启动时一次性扣除整轮消耗：",
	"燃料、冷却剂、激发剂、压缩空气",
	"压缩空气消耗速率:120mB/t",
	"空气不足反应照常运行但不发电",
	"冷却剂和激发剂可省略（倍率1）",
	"输出功率=基础×冷却效率×激发倍率",
	"激发剂按倍率同时加速烧燃料",
	"两种燃料混装或无处发电会爆炸"
]);

// 星辉注释：超越反应堆
mods.stellarlightresurrection.note.register("超越反应堆", [
	"在正上方或者正下方输入加热流体转化为等效热源",
	"储备用于升温/保温，此反应堆无需冷却剂",
	"引力槽下方可输入目标温度(上限8000万K)",
	"维持温度所需热源随温度线性增长",
	"升温/降温全程10秒线性完成",
	"引力槽放入引力相关物质立即启动引力场",
	"最终发电量为发电量乘上引力场/500",
]);

// 星辉注释：寰宇界传送门
mods.stellarlightresurrection.note.register("寰宇界传送门", [
    "结构成型后持续待机。",
    "成功执行每轮配方后一段时间内",
    "站在运行中的传送门顶面",
    "即可被传送至寰宇界。",
    "在寰宇界内按对应热键",
    "可返回主世界出生点。",
]);

// 星辉注释：世界之触
mods.stellarlightresurrection.note.register("世界之触", [
    "通过手动/IO和主控制器输入电路板基底",
    "辅料和流体通过仓室输入",
    "仅有正确的辅料和流体可以进入缓存",
    "输出电路板微液晶",
    "调律仪红绿蓝分别对应三种存储状态：",
    "关丨仅物品丨仅流体",
    "此机器具有10000条并行线程",
]);

// 星辉注释：液晶重塑器
mods.stellarlightresurrection.note.register("液晶重塑器", [
    "用于具象化世界之触的制作产物",
    "此机器具有10000条并行线程",
]);

// 星辉注释：大型航天工厂
mods.stellarlightresurrection.note.register("大型航天工厂", [
    "大规模的压缩机和元件制造台集成机",
    "此机器具有最大600条元件制造线程",
    "初始元件制作线程为20条",
    "范围内每有一台元件制造台增加20条线程",
], [
    <galacticraftcore:machine2:4>,
], [
    "此机器具有最大600条压缩线程",
    "初始元件制作线程为20条",
    "范围内每有一台压缩机增加5条线程",
    "范围内每有一台电动压缩机增加15条线程",
    "范围内每有一台高级压缩机增加30条线程",	
], [
    <galacticraftcore:machine:12>,
	<galacticraftcore:machine2>,
	<galacticraftcore:machine4>
]);

// 星辉注释：大型工程师站台
mods.stellarlightresurrection.note.register("大型工程师站台", [
    "大规模的工程师工作台和金属冲压机集成机",
    "此机器具有240条并行线程",
], [
    <immersiveengineering:wooden_device0:2>,
]);

// 星辉注释：宇宙融合机
mods.stellarlightresurrection.note.register("宇宙融合机", [
    "每次放入物品原来的时候会随机生成",
    "一条流体材料输入顺序序列",
    "并亮起上方激光指示灯",	
    "仅按照顺序输入流体并且不过量后",
    "流体材料会进入缓存进入下一步序列",
    "当输入顺序不匹配序列时",
    "会亮起下方激光指示灯并且排空流体缓存",		
], [
    <stellarlightresurrection:cosmic_fusion>,
]);