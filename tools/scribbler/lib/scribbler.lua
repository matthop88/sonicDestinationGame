local MOUSE = love.mouse

local ENGINE = requireRelative("lib/engine")

return {
    create = function(self, params)
        return ({
            init = function(self)
                self.prevX, self.prevY = MOUSE.getPosition()

                if __PARAMS["inFile"] then
                    self:readFromFile(__PARAMS["inFile"])
                end
                
                return self
            end,

            readFromFile = function(self, filename)
                ENGINE:readFromFile(filename)
            end,

            onSave = function(self, filename)
                getFileSaver():hide()
                MOUSE.setVisible(false)
                local scribblePath = "tools/scribbler/data/" .. filename
                print("Save Path: " .. scribblePath)
            end,

            draw   = function(self)
                ENGINE:draw()
            end,

            update = function(self, dt)
                ENGINE:update(dt)

                local x, y = MOUSE.getPosition()

                if self.prevX ~= x or self.prevY ~= y then
                    if MOUSE.isDown(1) then ENGINE:mousedragged(x, y)
                    else                    ENGINE:mousemoved(x, y)    end

                    self.prevX, self.prevY = x, y
                end
            end,

            handleKeypressed    = function(self, key)
                ENGINE:keypressed(key)
            end,

            handleKeyreleased   = function(self, key)
                ENGINE:keyreleased(key)
            end,

            handleMousepressed  = function(self, mx, my)
                ENGINE:mousepressed(mx, my)
            end,

            handleMousereleased = function(self, mx, my)
                ENGINE:mousereleased(mx, my)
            end,

        }):init()

    end,

}
