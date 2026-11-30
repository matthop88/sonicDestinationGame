--------------------------------------------------------------
--                    File Chooser Plugin                   --
--                        Version 0.1                       --
--                         PLUG-0034                        --
--------------------------------------------------------------

--[[
                       Short Description
                       -----------------
The File Chooser Plugin displays a dialog on the screen
where a file can be selected.
When the file is selected, a callback is called and the dialog
goes away.

                          Parameters
                          ----------
* x              - x coordinate of dialog box (default: 300)
* y              - y coordinate of dialog box (default: 100)
* w              - width  of dialog box       (default: 200)
* h              - height of dialog box       (default: 400)
* filePath       - path of directory where files can be found
* extension      - three character extension of file (defaults to .png)
* onFileSelected - call back when file is selected. Takes argument "file".
* visible        - whether dialog box is initially visible. Defaults to false.

--]]

local DIRECTORY_UTIL = require("lib/util/directoryUtil")

local GRAFX          = love.graphics
local MOUSE          = love.mouse

local COLORS         = require("game/constants/colors")
local LIST_ITEM      = require("lib/gui/components/lists/listItem")

return {
    create = function(self, params)
        
        local FILE_PATH = params.filePath
        local EXTENSION = params.extension or "png"
        local FONT      = GRAFX.newFont(20)

        MOUSE.setVisible(true)
            
        return {
            x = params.x or 300,
            y = params.y or 100,
            w = params.w or 200,
            h = params.h or 400,

            onFileSelected = params.onFileSelected,

            imageBuffer    = GRAFX.newCanvas(params.w or 200, params.h or 400),

            fileList       = nil,
            visible        = params.visible,

            delay          = 10,
            scale          = 1 / 64,
            scaleDelta     = 16,

            draw  = function(self)
                if self.visible and self.delay <= 0 then
                    GRAFX.setCanvas(self.imageBuffer)
                    self:drawPanel()
                    self:drawCaption()
                    self:drawFileList()
                    GRAFX.setCanvas()
                    self:drawBufferedImage()
                end
            end,

            drawPanel = function(self)
                GRAFX.setColor(COLORS.DARK_GREY)
                GRAFX.rectangle("fill", 0, 0, self.w, self.h)
                GRAFX.setColor(COLORS.PURE_WHITE)
                GRAFX.rectangle("line", 0, 0, self.w, self.h)
            end,

            drawCaption = function(self)
                GRAFX.setColor(COLORS.BURNT_ORANGE)
                GRAFX.rectangle("fill", 0, 0, self.w, 30)
                GRAFX.setColor(COLORS.JET_BLACK)
                GRAFX.setFont(FONT)
                GRAFX.printf("Please Select a File", 0, 3, self.w, "center")
                GRAFX.rectangle("line", 0, 0, self.w, 30)
            end,

            drawFileList = function(self)
                if self.fileList then
                    for _, listItem in ipairs(self.fileList) do
                        listItem:draw()
                    end
                end
            end,

            drawBufferedImage = function(self)
                GRAFX.setColor(COLORS.PURE_WHITE)
                GRAFX.draw(self.imageBuffer, self.x + self.w / 2, self.y + self.h / 2, 0, self.scale, self.scale, self.w / 2, self.h / 2)
            end,

            update = function(self, dt)
                local mx, my = MOUSE.getPosition()

                if self.visible then
                    if self.delay > 0 then
                        self.delay = self.delay - (60 * dt)
                    else
                        if self.scaleDelta ~= 0 then
                            self.scale = self.scale + (self.scaleDelta * self.scale * dt)
                            if self.scale > 1 then
                                self.scale = 1
                                self.scaleDelta = 0
                            elseif self.scale < 1 / 64 then
                                self.scale = 1 / 64
                                self.scaleDelta = 0
                                self.visible = false
                                self.fileList = nil
                            end
                        end
                    end
                    if self.fileList == nil then 
                        self:refreshFiles()
                    else
                        for _, listItem in ipairs(self.fileList) do listItem:update(dt, mx - self.x, my - self.y) end
                    end
                end
            end,

            refreshFiles = function(self)
                local files = DIRECTORY_UTIL:getFilesInDirectory(FILE_PATH, "." .. EXTENSION)
                self.fileList = {}
                local y = 50
                for _, filename in ipairs(files) do
                    table.insert(self.fileList, LIST_ITEM:create { text = filename, x = 0, y = y, w = self.w, fontSize = 20 })
                    y = y + 27
                end
            end,

            handleMousepressed = function(self, mx, my)
                if self.visible then
                    if mx > self.x and mx < self.x + self.w and my > self.y and my < self.y + self.h then
                        for _, listItem in ipairs(self.fileList) do
                            if listItem:handleMousepressed(mx - self.x, my - self.y) then
                                self.onFileSelected(listItem.text)
                            end
                        end
                    end

                    return true
                end
            end,

            handleKeypressed = function(self, key)
                if self.visible then
                    if key == "escape" then
                        self.onFileSelected("")
                    end
                    return true
                end
            end,

            show = function(self)
                self.visible = true
                self.scaleDelta = 16
                MOUSE.setVisible(true)
            end,

            hide = function(self)
                self.scaleDelta = -16
            end,

        }
    end,

}
