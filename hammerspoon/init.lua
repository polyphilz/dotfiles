local function pressFn(mods, key)
	if key == nil then
		key = mods
		mods = {}
	end

	return function() hs.eventtap.keyStroke(mods, key, 1000) end
end

local function remap(mods, key, pressFn)
	hs.hotkey.bind(mods, key, pressFn, nil, pressFn)	
end


remap({'ctrl'}, 'h', pressFn('left'))
remap({'ctrl'}, 'j', pressFn('down'))
remap({'ctrl'}, 'k', pressFn('up'))
remap({'ctrl'}, 'l', pressFn('right'))




-- Toggleable Cmd-Tab override: switch between Chrome windows only.
-- Ctrl+Cmd+Tab toggles this mode on/off.

local chromeCmdTabEnabled = false
local swallowTabKeyUp = false
local tabKeyCode = hs.keycodes.map["tab"]

-- Current Mission Control Space only.
-- "Google Chrome" must match hs.application:name().
local chromeFilter = hs.window.filter.new({ "Google Chrome" })
chromeFilter:setCurrentSpace(true)

local function chromeWindowsFrontToBack()
	local allowed = {}

	for _, win in ipairs(chromeFilter:getWindows()) do
		if win:id() and win:isVisible() and not win:isMinimized() then
			allowed[win:id()] = true
		end
	end

	local result = {}

	for _, win in ipairs(hs.window.orderedWindows()) do
		if win:id() and allowed[win:id()] then
			table.insert(result, win)
		end
	end

	return result
end

local function focusChromeWindow(direction)
	local wins = chromeWindowsFrontToBack()

	if #wins == 0 then
		hs.alert.show("No Chrome windows")
		return
	end

	if #wins == 1 then
		wins[1]:focus()
		return
	end

	local front = hs.window.frontmostWindow()
	local idx = nil

	if front and front:id() then
		for i, win in ipairs(wins) do
			if win:id() == front:id() then
				idx = i
				break
			end
		end
	end

	local nextIdx

	if idx == nil then
		nextIdx = 1
	else
		nextIdx = idx + direction

		if nextIdx > #wins then
			nextIdx = 1
		elseif nextIdx < 1 then
			nextIdx = #wins
		end
	end

	wins[nextIdx]:focus()
end

local function isCmdTabEvent(event)
	if event:getKeyCode() ~= tabKeyCode then
		return false
	end

	local flags = event:getFlags()

	-- Allow Cmd+Tab and Cmd+Shift+Tab.
	-- Do not intercept Ctrl+Cmd+Tab, since that is our toggle.
	return flags.cmd and not flags.ctrl and not flags.alt and not flags.fn
end

local cmdTabTap = hs.eventtap.new({
	hs.eventtap.event.types.keyDown,
	hs.eventtap.event.types.keyUp
}, function(event)
	if not chromeCmdTabEnabled then
		return false
	end

	local eventType = event:getType()

	-- Swallow the matching keyUp too, so Tab does not leak through.
	if eventType == hs.eventtap.event.types.keyUp
		and swallowTabKeyUp
		and event:getKeyCode() == tabKeyCode then
		swallowTabKeyUp = false
		return true
	end

	if not isCmdTabEvent(event) then
		return false
	end

	if eventType == hs.eventtap.event.types.keyDown then
		swallowTabKeyUp = true

		if event:getFlags().shift then
			focusChromeWindow(-1)
		else
			focusChromeWindow(1)
		end
	end

	-- Delete the event so native macOS Cmd-Tab does not run.
	return true
end)

local function setChromeCmdTabEnabled(enabled, notify)
	chromeCmdTabEnabled = enabled

	if chromeCmdTabEnabled then
		cmdTabTap:start()
		if notify then hs.alert.show("Cmd-Tab → Chrome windows") end
	else
		cmdTabTap:stop()
		if notify then hs.alert.show("Cmd-Tab → native apps") end
	end
end

hs.hotkey.bind({ "ctrl", "cmd" }, "tab", function()
	setChromeCmdTabEnabled(not chromeCmdTabEnabled, true)
end)

-- Start disabled.
setChromeCmdTabEnabled(false, false)