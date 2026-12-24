#loader crafttweaker reloadable

import crafttweaker.item.IItemStack;
import mods.jei.JEI;
import mods.randomtweaker.jei.IJeiUtils;

// ===================== 基岩采掘 JEI 界面 =====================
function initBedrockMineJEI() {
    JEI.createJei("bedrock_mine", "基岩采掘")
        .setModid("stlpigmod")
        .setIcon(<stellarlightresurrection:bedrock_miner>)
        .setBackground(IJeiUtils.createBackground(150, 50))
        .addRecipeCatalyst(<stellarlightresurrection:bedrock_miner>)

        // 左：基岩采掘镐
        .addSlot(IJeiUtils.createItemSlot("miner", 18, 15, true))
        // 中：基岩
        .addSlot(IJeiUtils.createItemSlot("bedrock", 62, 15, true))
        // 右：基岩碎块
        .addSlot(IJeiUtils.createItemSlot("chunk", 116, 15, false))

        .addElement(IJeiUtils.createArrowElement(86, 16, 0))
        .addElement(IJeiUtils.createFontInfoElement("使用基岩采掘器消耗电量挖掘基岩", 10, 40, 0x52575B))
    .register();
}

initBedrockMineJEI();

// ===================== JEI 展示配方 =====================
function showBedrockMineRecipe(tool as IItemStack, input as IItemStack, output as IItemStack) {
    JEI.createJeiRecipe("bedrock_mine")
        .addInput(tool)
        .addInput(input)
        .addOutput(output)
        .build();
}

// ===================== 基岩采掘配方 =====================
showBedrockMineRecipe(
    <stellarlightresurrection:bedrock_miner>,
    <minecraft:bedrock>,
    <stellarlightresurrection:raw_bedrock_chunk>
);