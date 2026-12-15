-- Clicked, a World of Warcraft keybind manager.
-- Copyright (C) 2026 Kevin Krol
--
-- This program is free software: you can redistribute it and/or modify
-- it under the terms of the GNU General Public License as published by
-- the Free Software Foundation, either version 3 of the License, or
-- (at your option) any later version.
--
-- This program is distributed in the hope that it will be useful,
-- but WITHOUT ANY WARRANTY; without even the implied warranty of
-- MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
-- GNU General Public License for more details.
--
-- You should have received a copy of the GNU General Public License
-- along with this program.  If not, see <https://www.gnu.org/licenses/>.

local AceGUI = LibStub("AceGUI-3.0")

--- @class Addon
local Addon = select(2, ...)

local Helpers = Addon.BindingConfig.Helpers
local Utils = Addon.Condition.Utils

Addon.BindingConfig = Addon.BindingConfig or {}

--- @class BindingInputConditionDrawer : BindingConditionDrawer
--- @field private checkbox ClickedCheckBox
--- @field private editbox ClickedEditBox?|ClickedAutoFillEditBox?
--- @field private negated ClickedCheckBox?
local Drawer = {}

--- @protected
function Drawer:Draw()
	local drawer = self.condition.drawer --[[@as InputDrawerConfig]]

	--- @param binding Binding
	--- @return boolean
	local function IsEnabled(binding)
		return Utils.HasEnabledFlag(Utils.GetLoadCondition(binding, self.condition))
	end

	--- @param binding Binding
	--- @return string
	local function GetText(binding)
		local load = Utils.GetLoadCondition(binding, self.condition)

		if drawer.format ~= nil then
			return drawer.format(load)
		end

		--- @type SimpleConditionValue|SimpleConditionValue[]?
		local value = load.value
		return type(value) == "table" and table.concat(value, "/") or tostring(value or "")
	end

	--- @param binding Binding
	--- @param value string
	local function SetText(binding, value)
		local load = Utils.GetLoadCondition(binding, self.condition)

		if not Utils.HasEnabledFlag(load) then
			return
		end

		if drawer.parse ~= nil then
			drawer.parse(load, value)
		else
			load.value = value
		end

		Utils.SetLoadCondition(binding, self.condition, load)
		Addon:ReloadBinding(binding, self.fieldName)
	end

	self.checkbox = Helpers:DrawConditionToggle(self.container, self.bindings, self.fieldName, self.condition, self.requestRedraw)

	if not Addon.TblUtil.ContainsByPredicate(self.bindings, IsEnabled) then
		return
	end

	-- editbox
	do
		--- @type ClickedAutoFillEditBox.Option[]?
		local items = self.requestAvailableValues()

		--- @param binding Binding
		--- @return string
		local function ValueSelector(binding)
			local text = GetText(binding)
			local spellId = tonumber(text)

			if items ~= nil and spellId ~= nil then
				for _, item in ipairs(items) do
					if spellId == item.spellId then
						return item.text
					end
				end
			end

			return text
		end

		--- @param widget ClickedEditBox|ClickedAutoFillEditBox
		--- @param event string
		--- @param value string
		--- @param previousValue string
		local function OnTextChanged(widget, event, value, previousValue)
			if drawer.validate ~= nil then
				widget:SetText(drawer.validate(value, previousValue, false))
			end
		end

		--- @return string[]
		local function GetTooltipText()
			--- @type string[]
			local result = { Addon.L[drawer.label] }
			local tooltip = drawer.tooltip

			if type(tooltip) == "string" then
				table.insert(result, tooltip)
			elseif type(tooltip) == "table" then
				for _, line in ipairs(tooltip) do
					table.insert(result, line)
				end
			end

			return result
		end

		--- @param widget ClickedEditBox|ClickedAutoFillEditBox
		--- @param event string
		--- @param value string
		--- @param previousValue string
		local function OnEnterPressed(widget, event, value, previousValue)
			value = string.trim(value)

			if drawer.validate ~= nil then
				value = drawer.validate(value, previousValue, true)
			end

			for _, binding in ipairs(self.bindings) do
				SetText(binding, value)
			end

			self.requestRedraw()
		end

		--- @param widget ClickedAutoFillEditBox
		--- @param event string
		--- @param value string
		--- @param match ClickedAutoFillEditBox.Option?
		local function OnSelect(widget, event, value, match)
			local spellId = (match ~= nil and match.spellId ~= nil) and tostring(match.spellId) or value

			for _, binding in ipairs(self.bindings) do
				SetText(binding, spellId)
			end
		end

		if items ~= nil then
			--- @param binding Binding
			--- @return boolean
			local function HasInvalidValue(binding)
				local text = GetText(binding)

				--- @param item ClickedAutoFillEditBox.Option
				--- @return boolean
				local function IsMatchingItem(item)
					return tostring(item.spellId) == text
				end

				return IsEnabled(binding) and not Addon.TblUtil.ContainsByPredicate(items, IsMatchingItem)
			end

			local hasInvalidValue = Addon.TblUtil.ContainsByPredicate(self.bindings, HasInvalidValue)

			self.editbox = AceGUI:Create("ClickedAutoFillEditBox") --[[@as ClickedAutoFillEditBox]]
			self.editbox:SetInputError(hasInvalidValue)
			self.editbox:SetValues(items)
			self.editbox:SetCallback("OnSelect", OnSelect)
		else
			self.editbox = AceGUI:Create("ClickedEditBox") --[[@as ClickedEditBox]]
		end

		self.editbox:SetCallback("OnTextChanged", OnTextChanged)
		self.editbox:SetCallback("OnEnterPressed", OnEnterPressed)
		self.editbox:SetRelativeWidth(0.5)

		Helpers:HandleWidget(self.editbox, self.bindings, ValueSelector, GetTooltipText)

		self.container:AddChild(self.editbox)
	end

	-- negate
	self.negated = Helpers:DrawNegateToggle(self.container, self.bindings, self.fieldName, self.condition, self.requestRedraw)
end

Addon.BindingConfig.BindingConditionDrawers = Addon.BindingConfig.BindingConditionDrawers or {}
Addon.BindingConfig.BindingConditionDrawers["input"] = Drawer
