#priority 100
#loader crafttweaker reloadable
import mods.ae2enhanced.SingularityChamber;
import mods.ae2enhanced.SingularityFuel;
import mods.ae2enhanced.BlackHole;
import mods.ae2enhanced.SingularityRitual;
import mods.ae2enhanced.AssemblyHub;

// 黑洞仓
BlackHole.removeRecipe("smart_blank_pattern");
BlackHole.removeRecipe("virtual_parallel_card_tier1");
BlackHole.removeRecipe("virtual_parallel_card_tier2");
BlackHole.removeRecipe("virtual_parallel_card_tier3");
BlackHole.removeRecipe("virtual_parallel_card_tier4");
BlackHole.removeRecipe("virtual_parallel_card_tier5");
BlackHole.removeRecipe("virtual_parallel_card_tier6");
BlackHole.removeRecipe("virtual_parallel_card_tier7");
BlackHole.removeRecipe("virtual_parallel_card_tier8");

// 奇点处理仓
SingularityChamber.removeRecipe("smart_blank_pattern");
SingularityChamber.addRecipe(<appliedenergistics2:material:47> * 8, [<contenttweaker:storage_component_physical_max> * 1], 2);

// 共形不变荷：从"永久存在"改为 +192000 tick（=9600秒）存在时间
SingularityFuel.removeFuel("conformal_invariant_charge");
SingularityFuel.addFuel("conformal_invariant_charge", <ae2enhanced:conformal_invariant_charge>, 192000);


// 稳态时空流形
BlackHole.removeRecipe("stable_spacetime_manifold");
BlackHole.addRecipe(<ae2enhanced:stable_spacetime_manifold>,
    [<stlpigmod:tesseract> * 1,  
     <contenttweaker:time_block> * 32,  
     <contenttweaker:quantum_anomaly> * 4]);

// 微分形式稳定单元
BlackHole.removeRecipe("differential_form_stabilizer");
BlackHole.addRecipe(<ae2enhanced:differential_form_stabilizer>,
    [<contenttweaker:heaven_star_capacitor> * 4,
     <contenttweaker:eternity_gear> * 16,
     <stlpigmod:ebbtide_ingot> * 1]);

// 共形不变荷
BlackHole.removeRecipe("conformal_invariant_charge");
BlackHole.addRecipe(<ae2enhanced:conformal_invariant_charge>,
    [<ae2enhanced:stable_spacetime_manifold> * 12,
     <ae2enhanced:differential_form_stabilizer> * 12,
     <contenttweaker:neverium_ingot> * 64,
     <contenttweaker:time_piece> * 8]);
