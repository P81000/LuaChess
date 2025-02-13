local Colors = require("assets.colors")
local Board = {}
Board.__index = Board

local board_size = 8
local screen_width, screen_height = love.graphics.getDimensions()

local board_height = screen_height * (4 / 5)
local board_width = board_height

local tile_size = board_height / board_size
local offset_x = (screen_width - board_width) / 2
local offset_y = (screen_height - board_height) / 2


function Board:new()
    local board = setmetatable({}, Board)
    board.tiles = {}

    for row = 1, board_size do
        board.tiles[row] = {}
        for col = 1, board_size do
            local color = ((row + col) % 2 == 0) and Colors.board.light or Colors.board.dark
            board.tiles[row][col] = { color = color, piece = nil }
        end
    end

    return board
end

function Board:draw()
    love.graphics.setColor(Colors.ui.background)
    love.graphics.rectangle("fill", 0, 0, screen_width, screen_height)

    for row = 1, board_size do
        for col = 1, board_size do
            local x = offset_x + (col - 1) * tile_size
            local y = offset_y + (row - 1) * tile_size

            love.graphics.setColor(self.tiles[row][col].color)
            love.graphics.rectangle("fill", x, y, tile_size, tile_size)
        end
    end
end

return Board
