-- 盗灵诀
local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("Gong_Nihilism_None1_Magic_DLJ");

function tbMagic:Init()
end

function tbMagic:TargetCheck(k,t)
	local npc = t;
	if npc.IsPuppet or npc.IsZombie or not npc:CanResurrection()then
		return false;
	end
	if npc.IsDeath or npc.IsLingering then
		return true;
	end
	return false;
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.TargetID = IDs[0];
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
		local target = ThingMgr:FindThingByID(self.TargetID)
		local npc = self.bind
		local N1 = target:GetProperty("NpcLingMaxValue");
		self.bind.PropertyMgr:ModifierProperty("NpcLingMaxValue",N1*0.5,0,0,0);
		npc.LuaHelper:AddPracticeResource("Ling",N1*0.5);
		self.bind.PropertyMgr:ModifierProperty("MaxAge",100,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_FabaoPowerAddP",100,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_SpellPowerAddP",100,0,0,0);
		self.bind.PropertyMgr:ModifierProperty("NpcFight_ShieldConversionRateAddP",100,0,0,0);
		ThingMgr:FindThingByID(self.TargetID).PropertyMgr:ModifierProperty("NpcLingMaxValue",-N1,0,0,0);
		target.LuaHelper:AddPracticeResource("Ling",-N1);
		CS.XiaWorld.ThingMgr.Instance:RemoveThing(ThingMgr:FindThingByID(self.TargetID),false,true)
	end
end

function tbMagic:OnGetSaveData()
	return nil;	
end

function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.TargetID = IDs[0]
end
