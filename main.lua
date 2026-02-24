local is_lovr = _G.lovr
local g_pass
local is_dirty = true

function getWindowSize()
  if is_lovr then
    pass = lovr.graphics.getWindowPass()
    return pass:getWidth(), pass:getHeight()
  else
    return love.window.getMode()
  end
end

function text(s, x, y)
    if is_lovr then
        g_pass:text(s, x, y, -3)
    else
        love.graphics.print(s, x, y)
    end
end

local set_camera = function (w, h)
  pass = g_pass
  pass:setProjection(0, 0, w, 0, h, 0, 10000)
end

function draw_fn()
  text('hello world', 0, 1.7, -3)
end

if is_lovr then
    lovr.draw = function(pass)
        g_pass = pass
        if is_dirty then
            local w, h = getWindowSize()
            set_camera(w, h)
            is_dirty = false
        end
        draw_fn()
    end
else
    love.draw = function()
        draw_fn(nil)
    end
end