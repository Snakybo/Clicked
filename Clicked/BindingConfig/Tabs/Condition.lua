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

--- @class BindingConditionDrawer
--- @field public fieldName string
--- @field public condition Condition
--- @field public bindings Binding[]
--- @field public container AceGUIContainer
--- @field public status table
--- @field public requestAvailableValues fun(): ...
--- @field public requestRedraw fun(dependendsOnly?: boolean)
--- @field public Draw? fun(self: BindingConditionDrawer)
--- @field public Update? fun(self: BindingConditionDrawer)

--- @class Addon
local Addon = select(2, ...)

Addon.BindingConfig = Addon.BindingConfig or {}

--- @class BindingConfigConditionTab : BindingConfigTab
--- @field public content RuntimeConditionSet
--- @field private drawers table<string, BindingConditionDrawer>
--- @field private status table
local BindingConditionTab = {
	drawers = {},
	status = {}
} --[[@as BindingConfigConditionTab]]

Addon.BindingConfig.BindingConditionTab = BindingConditionTab

--- @protected
function BindingConditionTab:Show()
end

--- @protected
function BindingConditionTab:Hide()
	table.wipe(self.drawers)
	table.wipe(self.status)
end

--- @protected
function BindingConditionTab:Redraw()
	table.wipe(self.drawers)

	for _, condition in ipairs(self.content.config) do
		local drawer = self:CreateDrawer(condition)

		if drawer ~= nil then
			self.drawers[condition.id] = drawer

			Addon:SafeCall(drawer.Draw, drawer)
		end
	end
end

--- @private
--- @param condition string
function BindingConditionTab:RedrawItem(condition)
	local drawer = self.drawers[condition]
	if drawer == nil then
		return
	end

	Addon:SafeCall(drawer.Update, drawer)
end

--- @private
--- @param condition Condition
--- @return BindingConditionDrawer?
function BindingConditionTab:CreateDrawer(condition)
	local template = Addon.BindingConfig.BindingConditionDrawers[condition.drawer.type]
	if template == nil then
		return nil
	end

	self.status[condition.id] = self.status[condition.id] or {}

	local impl = CreateFromMixins(template, {
		fieldName = condition.id,
		condition = condition,
		bindings = self.bindings,
		container = self.container,
		status = self.status[condition.id],
		requestAvailableValues = function()
			return self:GetAvailableValues(condition)
		end,
		--- @param dependendsOnly? boolean
		requestRedraw = function(dependendsOnly)
			if dependendsOnly then
				local graph = self.content.dependencyGraph[condition.id]

				for _, dependend in ipairs(graph) do
					self:RedrawItem(dependend)
				end
			else
				self.controller:RedrawTab()
			end
		end
	})

	return impl
end

--- @private
--- @param condition Condition
--- @return any[]
function BindingConditionTab:GetAvailableValues(condition)
	--- @type any[]
	local dependencies = {}

	if condition.dependencies ~= nil then
		for i, dependencyId in ipairs(condition.dependencies) do
			dependencies[i] = dependencies[i] or {}

			local dependency = Addon.Condition.Registry:FindConditionById(dependencyId)

			if dependency ~= nil then
				for _, binding in ipairs(self.bindings) do
					local load = Addon.Condition.Utils.GetLoadCondition(binding, dependency)

					if Addon.Condition.Utils.HasEnabledFlag(load) then
						for _, value in ipairs(Addon.Condition.Utils.UnpackLoadOption(load)) do
							if not Addon.TblUtil.Contains(dependencies[i], value) then
								table.insert(dependencies[i], value)
							end
						end
					end
				end
			end
		end
	end

	--- @type any[]
	local result = { Addon:SafeCall(condition.drawer.availableValues, Addon.TblUtil.Unpack(dependencies)) }
	table.remove(result, 1)

	--- @diagnostic disable-next-line: unknown-return-type
	return Addon.TblUtil.Unpack(result)
end
