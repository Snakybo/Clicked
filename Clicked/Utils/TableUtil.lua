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

--- @class Addon
local Addon = select(2, ...)

--- @class TableUtils
local TblUtil = {}

--- @type table<any, boolean>
local swap = {}

--- @param result boolean
--- @return boolean
local function ClearSwap(result)
	wipe(swap)
	return result
end

--- @generic T
--- @param tbl T[]
--- @param item T
--- @return boolean
function TblUtil.Contains(tbl, item)
	for i = 1, #tbl do
		if tbl[i] == item then
			return true
		end
	end

	return false
end

--- @generic T
--- @param tbl T[]
--- @param predicate fun(item: T): boolean
--- @return boolean
function TblUtil.ContainsByPredicate(tbl, predicate)
	for i = 1, #tbl do
		if predicate(tbl[i]) then
			return true
		end
	end

	return false
end

--- @generic K
--- @generic V
--- @param tbl table<K, V>
--- @param predicate fun(item: V): boolean
--- @return K?, V?
function TblUtil.FindByPredicate(tbl, predicate)
	for k, v in pairs(tbl) do
		if predicate(v) then
			return k, v
		end
	end

	return nil, nil
end

--- @generic T
--- @param tbl T[]
--- @param item T
--- @return integer
function TblUtil.IndexOf(tbl, item)
	for i = 1, #tbl do
		if tbl[i] == item then
			return i
		end
	end

	return 0
end

--- @generic T
--- @param tbl T[]
--- @param element T
--- @return boolean
function TblUtil.Remove(tbl, element)
	for i = #tbl, 1, -1 do
		if tbl[i] == element then
			table.remove(tbl, i)
			return true
		end
	end

	return false
end

--- @generic T
--- @param tbl T[]
--- @param predicate fun(item: T): boolean
--- @return boolean, T
function TblUtil.RemoveByPredicate(tbl, predicate)
	for i = #tbl, 1, -1 do
		local item = tbl[i]

		if predicate(item) then
			table.remove(tbl, i)
			return true, item
		end
	end

	return false, nil
end

--- @generic T
--- @param tbl1 T[]
--- @param tbl2 T[]
--- @return boolean
function TblUtil.Equivalent(tbl1, tbl2)
	if #tbl1 ~= #tbl2 then
		return false
	end

	for i = 1, #tbl1 do
		local element = tbl1[i]
		swap[element] = true
	end

	for i = 1, #tbl2 do
		local element = tbl2[i]

		if swap[element] == nil then
			return ClearSwap(false)
		end
	end

	return ClearSwap(true)
end

--- @generic T
--- @generic U
--- @param tbl T[]
--- @param selector fun(item: T): U
--- @return U[]
function TblUtil.Select(tbl, selector)
	local result = {}

	for i = 1, #tbl do
		local value = selector(tbl[i])

		if value ~= nil then
			table.insert(result, value)
		end
	end

	return result
end

--- @generic T
--- @param tbl T[]
--- @param ... T[]
function TblUtil.Combine(tbl, ...)
	for i = 1, select("#", ...) do
		--- @type T[]
		local other = select(i, ...)

		for j = 1, #other do
			table.insert(tbl, other[j])
		end
	end
end

--- @generic T : table
--- @param tbl T
--- @return T
function TblUtil.DeepCopy(tbl)
	--- @type T
	local result = {}

	--- @diagnostic disable-next-line: unknown-local-type
	for k, v in pairs(tbl) do
		if type(v) == "table" then
			result[k] = TblUtil.DeepCopy(v)
		else
			result[k] = v
		end
	end

	return result
end

--- @generic T : table
--- @param tbl T
--- @return T
function TblUtil.Copy(tbl)
	--- @type T
	local result = {}

	--- @diagnostic disable-next-line: unknown-local-type
	for k, v in pairs(tbl) do
		result[k] = v
	end

	return result
end

--- @generic T
--- @param tbl T[]
--- @return ...T
function TblUtil.Unpack(tbl)
	return unpack(tbl, 1, tbl.n)
end

Addon.TblUtil = TblUtil
