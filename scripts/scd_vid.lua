--[[
@title Schedule Video Recording
@chdk_version 1.4
@param h Start from Hour (0-23)
@default h 18
@range h 0 23
@param m Start from Minute (0-59)
@default m 30
@range m 0 59
@param e End at Hour (0-23)
@default e 18
@range e 0 23
@param a End at Minute (0-59)
@default a 30
@range a 0 59
@param d Loop Delay (sec)
@default d 5
@range d 1 60
]]

local capmode = require("capmode")

local target_mins = (h * 60) + m
local target_mins_end = (e * 60) + a

-- Helper function to get current camera time in minutes since midnight
local function get_current_mins()
    local now = os.date("*t")
    return (now.hour * 60) + now.min
end

print(string.format("Scheduled recording for %02d:%02d...", h, m))

-- Repeat delays while the clock is NOT > user-selected start time
while not (get_current_mins() > target_mins) do
    sleep(d * 1000) -- sleep takes milliseconds
end

print("Starting video recording!")

-- Ensure the camera is in record mode
if not get_mode() then
  set_record(1)
  sleep(1000)
end

-- Switch to video mode if the camera does not have a dedicated video button
if not get_video_button() then
  capmode.set("VIDEO_STD")
  sleep(500)
end

-- Start recording
if get_video_button() then
  click("video")
else
  press("shoot_full")
  sleep(300)
  release("shoot_full")
end

-- Repeat delays while the clock is NOT > user-selected end time
while not (get_current_mins() > target_mins_end) do
    sleep(d * 1000) -- sleep takes milliseconds
end

-- Stop recording
if get_video_button() then
  click("video")
else
  press("shoot_full")
  sleep(300)
  release("shoot_full")
end

