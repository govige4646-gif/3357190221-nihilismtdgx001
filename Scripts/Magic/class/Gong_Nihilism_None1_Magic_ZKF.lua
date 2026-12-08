-- 制傀法
local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("Gong_Nihilism_None1_Magic_ZKF");

function tbMagic:Init()
end

function tbMagic:TargetCheck(k, t)	
	local npc = t;
	if npc.IsPuppet or npc.IsZombie or not npc:CanResurrection()then
		return false;
	end
	if npc.IsLingering then
		return true;
	end
	return false;
end

function tbMagic:MagicEnter(IDs, IsThing)
	self.TargetID = IDs[0]
	self.target = ThingMgr:FindThingByID(self.TargetID)
	self.tLuaHelper = self.target.LuaHelper
	self.IsDisciple = self.tLuaHelper:IsDisciple()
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
		target:Resurrection();
		target.PropertyMgr.BodyData:RemoveAllDamange()
		self.tLuaHelper:SetCamp(g_emFightCamp.Player, true)
		self.tLuaHelper:AddGongBySense()
		target:AddLing(999999999999);
		target:SetSpecialFlag(g_emNpcSpecailFlag.FLAG_CANTRECOVERYLING,1)
		target.PropertyMgr:AddModifier("Gong_Nihilism_None1_Magic_ZKF");
		target:AddMood("Gong_Nihilism_None1_Magic_ZKF");
	end

	self.TargetID = nil
	self.target = nil
	self.IsDisciple = nil
	self.tLuaHelper = nil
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
