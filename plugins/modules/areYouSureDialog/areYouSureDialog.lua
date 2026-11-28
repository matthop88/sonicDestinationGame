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
        		-- Operate on params

        		return self
        	end,

        	--draw                = function(self)         end,
        	--update              = function(self, dt)     end,
        	--handleKeypressed    = function(self, key)    end,
        	--handleKeyreleased   = function(self, key)    end,
        	--handleMousepressed  = function(self, mx, my) end,
        	--handleMousereleased = function(self, mx, my) end,

        }):init(params)

    end,
}
