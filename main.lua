local Board = require("board")

function love.load()
    love.window.setMode(800, 600, { resizable = false })

    board = Board:new()
end

function love.draw()
    board:draw()
end

function love.resize(w, h)
    board = Board:new()
end
