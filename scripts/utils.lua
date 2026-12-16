function has(item, amount)
  local count = Tracker:ProviderCountForCode(item)
  amount = tonumber(amount)
  if not amount then
    return count > 0
  else
    return count >= amount
  end
end

function is_collected(section_path)
    local section = Tracker:FindObjectForCode(section_path)
    if not section then
        print("is_collected: section not found: " .. section_path)
        return false
    end
    return section.AccessibilityLevel == AccessibilityLevel.Cleared
end

function is_not_collected(section_path)
    return not is_collected(section_path)
end

function invert(func_name, ...)
    local func = _G[func_name]
    if type(func) ~= "function" then
        print("invert: no global function named " .. tostring(func_name))
        return false
    end
    return not func(...)
end