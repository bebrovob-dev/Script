local channel = "https://t.me/muscle_legendsssss"
local running = true

-- Функция меню
function ShowMenu()
    print("\n════════════════════════════")
    print("  🚀 ПОЛЁТ АКТИВЕН")
    print("════════════════════════════")
    print("  📌 Канал: " .. channel)
    print("  ⏱  Идёт симуляция...")
    print("────────────────────────────")
    print("  [1] Остановить полёт")
    print("  [2] Открыть канал вручную")
    print("  [3] Выход")
    print("════════════════════════════")
    print("  👆 Введите номер команды:")
end

-- Открываем канал
os.execute("termux-open-url " .. channel)

-- Основной цикл
local counter = 0
while running do
    counter = counter + 1
    
    -- Показываем меню каждые 10 секунд
    if counter % 20 == 1 then
        ShowMenu()
    end
    
    -- Имитация полёта
    io.write("🔄 Пролёт #" .. counter .. "   \r")
    io.flush()
    
    -- Проверка ввода (неблокирующая)
    local cmd = io.read(0)
    if cmd then
        cmd = cmd:match("%d")
        if cmd == "1" or cmd == "2" or cmd == "3" then
            if cmd == "1" then
                running = false
                print("\n🛑 Полёт остановлен!")
            elseif cmd == "2" then
                print("\n📱 Открываю канал...")
                os.execute("termux-open-url " .. channel)
            elseif cmd == "3" then
                running = false
                print("\n👋 Выход...")
                os.exit()
            end
        end
    end
    
    os.execute("sleep 1")  -- пауза 1 секунда
end

print("\n✅ Полёт завершён!")
print("📊 Всего пролётов: " .. counter)
