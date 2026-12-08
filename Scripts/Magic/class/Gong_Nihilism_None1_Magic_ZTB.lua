--化傀诀
local tbTable = GameMain:GetMod("MagicHelper");
local tbMagic = tbTable:GetMagic("Gong_Nihilism_None1_Magic_ZTB");

function tbMagic:Init()
end

function tbMagic:EnableCheck(npc)
	return true;
end

function tbMagic:TargetCheck(key, t)	
	 return true;
end

function tbMagic:MagicEnter(IDs, IsThing)

end

function tbMagic:MagicStep(dt, duration)	
	self:SetProgress(duration/self.magic.Param1);
	if duration >=self.magic.Param1  then
		return 1;	
	end
	return 0;
end

--施展完成/失败 success是否成功
function tbMagic:MagicLeave(success)
	if success == true then		
		if self.bind ~= nil then
			self.bind.LuaHelper:TriggerStory("Gong_Nihilism_None1_Magic_ZTB");
		end
	end
end

--存档 如果没有返回空 有就返回Table(KV)
function tbMagic:OnGetSaveData()
	
end

--读档 tbData是存档数据 IDs和IsThing同进入
function tbMagic:OnLoadData(tbData,IDs, IsThing)	
	self.targetId = IDs[0];--获取目标信息
end
