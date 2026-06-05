-- Bagnon_ItemLevel -- backported for WotLK 3.3.5a (Warmane Icecrown)
-- Original by Lars "Goldpaw" Norberg

-- Using the Bagnon way to retrieve names, namespaces and stuff
local MODULE = ...
local ADDON, Addon = MODULE:match("[^_]+"), _G[MODULE:match("[^_]+")]
local ItemLevel = Bagnon:NewModule("ItemLevel", Addon)

-- Lua API
local _G = _G
local select = select
local tonumber = tonumber

-- WoW API (all available in WotLK 3.3.5)
local CreateFrame = _G.CreateFrame
local GetItemInfo = _G.GetItemInfo
local GetItemQualityColor = _G.GetItemQualityColor

-- Cache of itemlevel font strings, keyed by button frame
local cache = {}

-- Create the font string on a button the first time we need it
local initButton = function(self)
	-- Extra frame layer to sit above glow and border textures
	local holder = _G[self:GetName().."ExtraInfoFrame"]
		or CreateFrame("Frame", self:GetName().."ExtraInfoFrame", self)
	holder:SetAllPoints()

	local itemLevel = holder:CreateFontString()
	itemLevel:SetDrawLayer("ARTWORK")
	itemLevel:SetPoint("TOPLEFT", 2, -2)
	itemLevel:SetFontObject(_G.NumberFont_Outline_Med or _G.NumberFontNormal)
	itemLevel:SetFont(itemLevel:GetFont(), 14, "OUTLINE")
	itemLevel:SetShadowOffset(1, -1)
	itemLevel:SetShadowColor(0, 0, 0, .5)

	-- Move Pawn upgrade icon out of the way if present
	local upgradeIcon = self.UpgradeIcon
	if upgradeIcon then
		upgradeIcon:ClearAllPoints()
		upgradeIcon:SetPoint("BOTTOMRIGHT", 2, 0)
	end

	cache[self] = itemLevel
	return itemLevel
end

-- WotLK-only update: no artifact relics, no GetDetailedItemLevelInfo
local updateButton = function(self)
	local itemLink = self:GetItem()
	if itemLink then
		local itemLevel = cache[self] or initButton(self)

		-- GetItemInfo returns: name, link, rarity, iLevel, minLevel, type,
		--   subType, stackCount, equipLoc, texture, sellPrice
		local _, _, itemRarity, iLevel, _, _, _, _, itemEquipLoc = GetItemInfo(itemLink)

		-- Show item level only for equipable items with rarity > Uncommon (green+)
		if (itemRarity and itemRarity > 1) and (itemEquipLoc and _G[itemEquipLoc]) then
			local r, g, b = GetItemQualityColor(itemRarity)
			itemLevel:SetTextColor(r, g, b)
			itemLevel:SetText(iLevel or "")
		else
			itemLevel:SetText("")
		end
	else
		if cache[self] then
			cache[self]:SetText("")
		end
	end
end

ItemLevel.OnEnable = function(self)
	hooksecurefunc(Bagnon.ItemSlot, "Update", updateButton)
end
