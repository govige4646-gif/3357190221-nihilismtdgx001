--千傀大法
local tbTable = GameMain:GetMod("_ModifierScript")
local tbModifier = tbTable:GetModifier("Gong_Nihilism_None1_Magic_QKDF")

--注意：自定义modidifer要注意离开的时候将自定义效果移除
--进入modifier
function tbModifier:Enter(modifier, npc)

end

--modifier step
function tbModifier:Step(modifier,npc,dt)
	local ling = npc.LingV;
	if ling < 100 then
		npc.PropertyMgr:RemoveModifier("Gong_Nihilism_None1_Magic_QKDF");
		npc.PropertyMgr:AddModifier("Gong_Nihilism_None1_Magic_QKDF_Delete");
	else
	return 0
	end
end

--层数更新
function tbModifier:UpdateStack(modifier,npc,add)
	
end

--离开modifier
function tbModifier:Leave(modifier,npc)
	
end

--获取存档数据
function tbModifier:OnGetSaveData()
	return nil
end

--载入存档数据
function tbModifier:OnLoadData(modifier,npc,tbData)

end