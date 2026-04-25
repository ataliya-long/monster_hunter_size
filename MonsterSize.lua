-- ==========================================
-- 怪物猎人荒野：尺寸自定义切换插件
-- ==========================================

local current_mode = "大金"
local size_value = 130

-- 1. 定义函数和类型
local lottery_type = sdk.find_type_definition("app.user_data.EmParamRandomSize.cRandomSizeData")
local lottery_method = lottery_type:get_method("lottery(System.Int32)")

-- 2. 拦截逻辑
sdk.hook(lottery_method, 
    function(args) end, 
    function(retval)
        -- 直接返回我们设定的值
        return sdk.to_ptr(size_value)
    end
)

-- 3. 制作交互菜单 (按 Insert 键在 Script Generated UI 里看)
re.on_draw_ui(function()
    if imgui.tree_node("尺寸锁定助手") then
        if imgui.button("锁定大金 (130)") then
            size_value = 130
            current_mode = "大金"
        end
        if imgui.button("锁定大银 (118)") then
            size_value = 118
            current_mode = "大银"
        end
        if imgui.button("锁定普通 (100)") then
            size_value = 100
            current_mode = "普通"
        end
        if imgui.button("锁定小金 (88)") then
            size_value = 88
            current_mode = "小金"
        end
        imgui.text("当前模式: " .. current_mode .. " [值: " .. size_value .. "]")
        imgui.separator()
        imgui.text("注意：修改后需重新进入地图或刷新怪物生效")
        imgui.text("对6星单体怪物有效,组队不建议使用可能不稳定")
        imgui.tree_pop()
    end
end)

-- 4. 屏幕提示
re.on_frame(function()
    draw.filled_rect(50, 50, 280, 40, 0xAA000000)
    draw.text("尺寸锁定模式: " .. current_mode .. " (" .. size_value .. ")", 60, 60, 0xFF00FF00)
end)