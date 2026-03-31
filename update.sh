#!/bin/bash
# RemnaNode Auto-Update Script
# Performs:
# 1. remnanode update (attempt 1) - confirm 'yes' to prompts
# 2. remnanode update (attempt 2) - ensure latest state
# 3. remnanode core-update - select 2nd option, decline backup
if command -v remnanode &> /dev/null && [ -f /opt/remnanode/docker-compose.yml ]; then
    echo "Настройка logrotate для RemnaNode (пункт 16)..."
    
    # Переходим в директорию RemnaNode и запускаем CLI с опцией 16
    cd /opt/remnanode || exit 1
    
    # Автоматические ответы: y на overwrite, y на run now, y на restart
    (
        echo "16"  # Выбор пункта 16
        sleep 2
        echo "y"   # Overwrite logrotate config
        sleep 1
        echo "y"   # Run logrotate now  
        sleep 3
        echo "y"   # Restart RemnaNode
        sleep 2
    ) | remnanode
    
    echo "✅ Logrotate настроен автоматически (директория /var/log/remnanode/, volume добавлен, сервис перезапущен)"
else
    echo "⚠️  RemnaNode CLI не найден или docker-compose.yml отсутствует"
fi
echo "🚀 Starting RemnaNode Update Sequence..."

echo "--- [1/3] Running first node update ---"
# Pipe 'y' to confirm updates/migrations
printf "y\ny\ny\n" | sudo remnanode update || true

echo "--- [2/3] Running second node update (ensure latest version) ---"
printf "y\ny\ny\n" | sudo remnanode update

echo "--- [3/3] Updating Xray Core to Option 2 ---"
# Input sequence:
# 2 = Select 2nd version in menu
# n = Do NOT keep backup file
printf "1\nn\n" | sudo remnanode core-update

echo "✅ Automation finished!"
