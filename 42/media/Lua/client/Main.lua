print("=== MAIN.LUA LOADED ===")

-- Переменная-переключатель (по умолчанию включено)
local isHUDEnabled = true

local function drawZombieHealth()
    -- Если выключено, сразу выходим из функции
    if not isHUDEnabled then return end

    local player = getPlayer()
    if not player then return end

    local zombies = getCell():getZombieList()
    if not zombies then return end

    for i = 0, zombies:size() - 1 do
        local zombie = zombies:get(i)

        if zombie and zombie.getX and zombie.getY then
            local dx = player:getX() - zombie:getX()
            local dy = player:getY() - zombie:getY()
            local dist = math.sqrt(dx * dx + dy * dy)

            if dist < 5 then
                -- Проверка на один этаж (Z)
                if player:getZ() == zombie:getZ() then
                    local hp = zombie:getHealth()
                    if hp then
                        local hpPercent = math.floor(hp * 100)
                        
                        -- Настройка цветов
                        local r, g, b = 1, 1, 1
                        
                        if hp > 2.0 then
                            r, g, b = 0.0, 1.0, 0.0 -- Зеленый
                        elseif hp > 1.0 then
                            r, g, b = 1.0, 1.0, 0.0 -- Желтый
                        elseif hp > 0.5 then
                            r, g, b = 1.0, 0.5, 0.0 -- Оранжевый
                        else
                            r, g, b = 1.0, 0.0, 0.0 -- Красный
                        end

                        local screenX, screenY = ISCoordConversion.ToScreen(zombie:getX(), zombie:getY(), zombie:getZ(), 0)

                        if screenX and screenY then
                            getTextManager():DrawString(UIFont.Medium, screenX, screenY - 138, tostring(hpPercent) .. "HP", r, g, b, 1)
                        end
                    end
                end
            end
        end
    end
end

-- Отрисовка каждый кадр
Events.OnPostRender.Add(drawZombieHealth)

-- Обработчик нажатия клавиш
local function onKeyPressed(key)
    -- key == Keyboard.KEY_F8 (F8 на клавиатуре)
    -- Если захочешь другую клавишу, посмотри список в Keyboard.KEY_...
    if key == Keyboard.KEY_F8 then
        isHUDEnabled = not isHUDEnabled -- Переключаем состояние
    end
end

-- Привязываем функцию к событию нажатия клавиш
Events.OnKeyPressed.Add(onKeyPressed)