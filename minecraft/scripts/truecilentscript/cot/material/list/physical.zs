#loader contenttweaker
import mods.contenttweaker.Block;
import mods.contenttweaker.VanillaFactory;
import mods.contenttweaker.Item;




// 1. 反质子
val antiproton as Item = VanillaFactory.createItem("antiproton");
antiproton.maxStackSize = 64;
antiproton.rarity = "EPIC"; // 史诗级稀有度，匹配粒子稀缺性
antiproton.glowing = true; // 附魔发光效果，区分特殊粒子
antiproton.register();

// 2. 电子
val electron as Item = VanillaFactory.createItem("electron");
electron.maxStackSize = 64;
electron.rarity = "RARE";
electron.glowing = true;
electron.register();

// 3. 胶子
val gluon as Item = VanillaFactory.createItem("gluon");
gluon.maxStackSize = 64;
gluon.rarity = "EPIC";
gluon.glowing = true;
gluon.register();

// 4. 反中子
val antineutron as Item = VanillaFactory.createItem("antineutron");
antineutron.maxStackSize = 64;
antineutron.rarity = "RARE";
antineutron.glowing = true;
antineutron.register();

// 5. 光子
val photon as Item = VanillaFactory.createItem("photon");
photon.maxStackSize = 64;
photon.rarity = "RARE";
photon.glowing = true;
photon.register();

// 6. 正电子
val positron as Item = VanillaFactory.createItem("positron");
positron.maxStackSize = 64;
positron.rarity = "EPIC";
positron.glowing = true;
positron.register();

// 7. 上夸克
val up_quark as Item = VanillaFactory.createItem("up_quark");
up_quark.maxStackSize = 64;
up_quark.rarity = "EPIC";
up_quark.glowing = true;
up_quark.register();

// 8. 下夸克
val down_quark as Item = VanillaFactory.createItem("down_quark");
down_quark.maxStackSize = 64;
down_quark.rarity = "EPIC";
down_quark.glowing = true;
down_quark.register();

// 9. 反下夸克
val antidown_quark as Item = VanillaFactory.createItem("antidown_quark");
antidown_quark.maxStackSize = 64;
antidown_quark.rarity = "EPIC";
antidown_quark.glowing = true;
antidown_quark.register();

// 10. 反上夸克
val antiup_quark as Item = VanillaFactory.createItem("antiup_quark");
antiup_quark.maxStackSize = 64;
antiup_quark.rarity = "EPIC";
antiup_quark.glowing = true;
antiup_quark.register();

// 11. 质子
val proton as Item = VanillaFactory.createItem("proton");
proton.maxStackSize = 64;
proton.rarity = "RARE"; 
proton.glowing = true; 
proton.register();

// 12. 中子
val neutron as Item = VanillaFactory.createItem("neutron");
neutron.maxStackSize = 64;
neutron.rarity = "RARE";
neutron.glowing = true;
neutron.register();