--[[
@title Schedule Picture
@chdk_version 1.4
@param h Target Hour (0-23)
@default h 18
@range h 0 23
@param m Target Minute (0-59)
@default m 30
@range m 0 59
@param d Loop Delay (sec)
@default d 5
@range d 1 60
]]

local target_mins = (h * 60) + m

-- Helper function to get current camera time in minutes since midnight
local function get_current_mins()
    local now = os.date("*t")
    return (now.hour * 60) + now.min
end

print(string.format("Scheduled shoot for %02d:%02d...", h, m))

-- Repeat delays while the clock is NOT > user-selected time
while not (get_current_mins() > target_mins) do
    sleep(d * 1000) -- sleep takes milliseconds
end

print("Starting shoot!")
shoot() -- shoot!
