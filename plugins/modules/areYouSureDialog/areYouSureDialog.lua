--------------------------------------------------------------
--                 AreYouSure Dialog Plugin                 --
--                        Version 0.1                       --
--                         PLUG-0037                        --
--------------------------------------------------------------

--[[
                       Short Description
                       -----------------
The "Are You Sure" Dialog Plugin displays a dialog on the screen
where a customizable message is displayed to the user.
The user can either click on "OK" or "Cancel" buttons.
Each button has an optional callback that can be set up.

                          Parameters
                          ----------
* x          - x coordinate of dialog box (default: 325)
* y          - y coordinate of dialog box (default: 200)
* w          - width  of dialog box       (default: 150)
* h          - height of dialog box       (default: 200)
* okText     - label of OK button         (default: "OK")
* cancelText - label of Cancel button     (default: "Cancel")
* onOK       - callback when OK     is pressed
* onCancel   - callback when Cancel is pressed

--]]

return {
    create = function(self, params)
        
        return ({
           
            init = function(self, params)
                self.x          = params.x          or 325
                self.y          = params.y          or 200
                self.w          = params.w          or 150
                self.h          = params.h          or 200
                self.okText     = params.okText     or "OK"
                self.cancelText = params.cancelText or "Cancel"
                self.onOK       = params.onOK       or function() print("OK Clicked")     end
                self.onCancel   = params.onCancel   or function() print("Cancel Clicked") end
                
                self.dialog     = require("lib/gui/components/dialogs/dialog"):create {
                    x          = self.x,
                    y          = self.y,
                    w          = self.w,
                    h          = self.h,
                    caption    = "Are You Sure?",
                    okText     = self.okText,
                    cancelText = self.cancelText,
                    visible    = false,
                    onOK       = self.onOK,
                    onCancel   = self.onCancel,
                }

                return self
            end,

            draw = function(self)
                self.dialog:draw()
            end,

            handleKeypressed = function(self, key)
                return self.dialog:handleKeypressed(key)
            end,

            handleMousepressed = function(self, mx, my)
                return self.dialog:handleMousepressed(mx, my)
            end,

            handleMousereleased = function(self, mx, my)
                return self.dialog:handleMousereleased(mx, my)
            end,

            update = function(self, dt)
                self.dialog:update(dt)
            end,

            show = function(self)
                self.dialog:show()
            end,

            hide = function(self)
                self.dialog:hide()
            end,
        }):init(params)

    end,
}
