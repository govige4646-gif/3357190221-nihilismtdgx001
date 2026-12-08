-- 千傀大法
local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("Gong_Nihilism_None1_Magic_QKDF");


function tbMagic:Init()
end

function tbMagic:TargetCheck(k, t)
	if t == nil or t.ThingType ~= CS.XiaWorld.g_emThingType.Npc then
		return false;
	end
	if t.Race.RaceType == CS.XiaWorld.g_emNpcRaceType.Animal then
		return false;
	end
	if t.ThingType == CS.XiaWorld.g_emThingType.Npc and t.IsDeath == true then
		return true;
	else
		return false;
	end
end


function tbMagic:MagicEnter(IDs, IsThing)

end

function tbMagic:MagicStep(dt, duration)
	self:SetProgress(duration/self.magic.Param1);
	if duration >= self.magic.Param1 then	
		return 1;	
	end
	return 0;
end

function tbMagic:MagicLeave(success)
	if success == true then
	local self = self.bind;
	local npc = CS.XiaWorld.NpcRandomMechine.RandomNpc("Human");
	NpcMgr:AddNpc(npc,self.Key,Map,CS.XiaWorld.Fight.g_emFightCamp.Player);
	ThingMgr:EquptNpc(npc,0,CS.XiaWorld.g_emNpcRichLable.Richest);
	local gongname = self.LuaHelper:GetGongName();
	local gonglevel = self.LuaHelper:GetGRank();
	npc.PropertyMgr.Practice:Up2Disciple("Gong_Nihilism_None1_MK",gonglevel-1);
	npc.PropertyMgr.Practice:RandomTree();

	local npcitems = npc.Bag.m_lisItems -- 获取NPC身上物品列表
	for i= 0,npcitems.Count-1 do -- 删除NPC 身上物品
	 ThingMgr:RemoveThing(npcitems[0])
	end

	local list = npc.Equip:FindFabao();
	for k,v in pairs(list) do;
	npc.Equip:UnEquipItem(v);
	ThingMgr:RemoveThing(v);
	end

	local ling = self.LingV;
	self.LuaHelper:AddPracticeResource("Ling",-ling);

	local save = npc.PropertyMgr:GetSaveData();
	save.BodyData.HealthValue = 300
	save.BodyData.DID = 1
	save.BodyData.Damages:Clear()
	save.BodyData.RemoveParts:Clear()
	npc.PropertyMgr.BodyData:AfterLoad(save)
	npc.PropertyMgr.BodyData:RemoveAllDamange()

	local N1 = self:GetProperty("NpcLingMaxValue");
	local N2 = self:GetProperty("MaxAge");
	local N3 = self:GetProperty("NpcFight_FabaoPowerAddP");
	local N4 = self:GetProperty("NpcFight_FabaoLingRecoverAddP");
	local N5 = self:GetProperty("NpcFight_FabaoMaxLingAddP");
	local N6 = self:GetProperty("NpcFight_ShieldConversionRateAddP");
	local N7 = self:GetProperty("ToleranceTMin");
	local N8 = self:GetProperty("ToleranceTMax");
	local N9 = self:GetProperty("FabaoMake_SuccessRateAddV");
	local N10 = self:GetProperty("DanMake_SuccessRateAddV");
	local N11 = self:GetProperty("WorldMapFlySpeedAddP");
	local N12 = self:GetProperty("NpcFight_FabaoFlySpeedAddP");
	local N13 = self:GetProperty("NpcFight_FabaoTurnSpeedAddP");
	local N14 = self:GetProperty("LingAbsorbSpeed");
	local N15 = self:GetProperty("FabaoMake_QualityAddV");
	local N16 = self:GetProperty("FabaoMake_LingInheritRateAddV");
	local N17 = self:GetProperty("FabaoMake_SpeedAddV");
	local N18 = self:GetProperty("MindStateBaseValue");
	local N19 = self:GetProperty("NpcFight_FabaoTrailingLengthAddP");
	local N20 = self:GetProperty("NpcFight_FabaoLingRecoverK");
	local N21 = self:GetProperty("NpcFight_SpellCastTimeAddP");
	local N22 = self:GetProperty("DanMake_SpeedAddV");
	local N23 = self:GetProperty("DanMake_YieldAddP");
	local N24 = self:GetProperty("BaseEmotionAddV");
	local N25 = self:GetProperty("DeepPracticeSpeedSpecialCoefficient");
	local N26 = self:GetProperty("PainTolerance");
	local N27 = self:GetProperty("RecoveryPower");
	local N28 = self:GetProperty("NpcFight_FabaoRepelResistanceAddV");
	local N29 = self:GetProperty("PotentialOfBasepracticeAddValue");
	local N30 = self:GetProperty("NutritionToJingYuanK");
	local N31 = self:GetProperty("MoveSpeed");
	local N32 = self:GetProperty("NpcFight_SpellPowerAddP");
	local N33 = self:GetProperty("NpcFight_SpellLingCostAddP");
	local N34 = self:GetProperty("MagicDamageRecoveryPowerAddV");
	local N35 = self:GetProperty("NpcFight_FabaoNum");
	local N36 = self:GetProperty("FabaoMake_TwelveRateChance");
	local N37 = self:GetProperty("NpcFight_SpellCoolDownAddP");
	local N38 = self:GetProperty("NpcFight_SneakValue");
	local N39 = self:GetProperty("NpcFight_ZhenEnginePower");
	local N40 = self:GetProperty("NpcFight_ZhenKeyPointNum");
	local N41 = self:GetProperty("NpcFight_ShieldResistanceToJin");
	local N42 = self:GetProperty("NpcFight_ShieldResistanceToMu");
	local N43 = self:GetProperty("NpcFight_ShieldResistanceToShui");
	local N44 = self:GetProperty("NpcFight_ShieldResistanceToHuo");
	local N45 = self:GetProperty("NpcFight_ShieldResistanceToTu");
	local N46 = self:GetProperty("ComfyTMin");
	local N47 = self:GetProperty("ComfyTMax");
	local N48 = self:GetProperty("ToleranceTMin");
	local N49 = self:GetProperty("ToleranceTMax");

	npc.PropertyMgr:SetPropertyOverwrite("NpcLingMaxValue",ling*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("MaxAge",N2*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoPowerAddP",N3*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverAddP",N4*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoMaxLingAddP",N5*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldConversionRateAddP",N6*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMin",N7*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMax",N8*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_SuccessRateAddV",N9*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("DanMake_SuccessRateAddV",N10*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("WorldMapFlySpeedAddP",N11*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoFlySpeedAddP",N12*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoTurnSpeedAddP",N13*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("LingAbsorbSpeed",N14*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_QualityAddV",N15*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_LingInheritRateAddV",N16*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_SpeedAddV",N17*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("MindStateBaseValue",N18*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoTrailingLengthAddP",N19*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoLingRecoverK",N20*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellCastTimeAddP",N21*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("DanMake_SpeedAddV",N22*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("DanMake_YieldAddP",N23*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("BaseEmotionAddV",N24*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("DeepPracticeSpeedSpecialCoefficient",N25*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("PainTolerance",N26*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("RecoveryPower",N27*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoRepelResistanceAddV",N28*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("PotentialOfBasepracticeAddValue",N29*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NutritionToJingYuanK",N30*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("MoveSpeed",N31*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellPowerAddP",N32*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellLingCostAddP",N33*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("MagicDamageRecoveryPowerAddV",N31*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_FabaoNum",N35*1);
	npc.PropertyMgr:SetPropertyOverwrite("FabaoMake_TwelveRateChance",N36*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SpellCoolDownAddP",N37*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_SneakValue",N38*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ZhenEnginePower",N39*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ZhenKeyPointNum",N40*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToJin",N41*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToMu",N42*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToShui",N43*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToHuo",N44*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("NpcFight_ShieldResistanceToTu",N45*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("ComfyTMin",N46*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("ComfyTMax",N47*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMin",N48*0.7);
	npc.PropertyMgr:SetPropertyOverwrite("ToleranceTMax",N49*0.7);

	npc:AddLing(1000000000000+ling);

	npc.AutoWear = false;

	local selfname = npc:GetName()
	local name = string.format("魔傀·%s",selfname)
	npc:SetName(name);

	npc.PropertyMgr:AddModifier("Gong_Nihilism_None1_Magic_QKDF");
	npc:AddMood("Gong_Nihilism_None1_Magic_QKDF");
	end

	self.TargetID = nil
	self.target = nil
end

function tbMagic:OnGetSaveData()
	return {IsDisciple = self.IsDisciple};	
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.TargetID = IDs[0]
	self.target = CS.XiaWorld.ThingMgr.Instance:FindThingByID(self.TargetID)
	self.tLuaHelper = self.target.LuaHelper
	self.IsDisciple = tbData.IsDisciple
end
