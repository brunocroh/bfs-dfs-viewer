
local matrix = {}
local M = {}

local length = 20
local cellWidth = 35
local cellgap = 40
local queue = {}
local lastUpdate = 0
local offset = 8
local prev = nil
local randomness = 3

function love.load()

  for i = 1, length-1, 1 do
    matrix[i] = {}
    for j = 1, length-1, 1 do
        local value = math.maxinteger
        if math.random(randomness) == randomness then
          value = 2
        end
      matrix[i][j] = {
        x = i*cellgap,
        y = j*cellgap,
        width = cellWidth,
        height = cellWidth,
        value= value
      }
    end
  end

  love.window.setMode(1200, 1000)
end

function love.update(dt)
  lastUpdate = lastUpdate - dt
  if #queue > 0 then
    if lastUpdate < 0 then
      local cell = table.remove(queue, 1)
      local x = cell.x
      local y = cell.y

      if prev ~= nil then
        prev.value = 1
      end

      matrix[x][y].value = 3
      prev = matrix[x][y]

      M:process(x+1, y)
      M:process(x-1, y)
      M:process(x, y+1)
      M:process(x, y-1)

      if offset > 0 then
        lastUpdate = 0.2
        offset = offset - 1
      else
        lastUpdate = 0.03
      end
    end
  end
end

function love.draw()
  for i, line in pairs(matrix) do
    for j, cell in pairs(line) do
      if cell.value ~= math.maxinteger then
        if cell.value == 3 then
          love.graphics.setColor(0, 200, 0)
        elseif cell.value == 2 then
          love.graphics.setColor(200, 0, 0)
        else
          love.graphics.setColor(255, 255, 255)
        end

        love.graphics.rectangle("fill", cell.x, cell.y, cell.width, cell.height)
      else
          love.graphics.setColor(255, 255, 255)
        love.graphics.rectangle("line", cell.x, cell.y, cell.width, cell.height)
      end
    end
  end
end

function love.keypressed(key)
  if key == 'r' then
    love.event.quit('restart')
  end

end

function love.mousepressed(x, y, button)
  if button == 1 then
    local i = math.floor(x/cellgap)
    local j = math.floor(y/cellgap)
    M:process(i, j)
  end
end

function M:process(x, y)
  if x > 0 and #matrix >= x then
    if y > 0 and #matrix[x] >= y then
      local cell = matrix[x][y]
      print(cell)
      if cell.value == math.maxinteger then
        cell.value = 1
        table.insert(queue, {
          x = x,
          y = y,
        })
      end
    end
  end
end
