#!/bin/bash

# Простой скрипт для очистки старых логов
# Автор: Stepan

# Проверка аргументов
if [ $# -ne 2 ]; then
    echo "Использование: $0 <директория> <количество_дней>"
    echo "Пример: $0 /var/log 30"
    exit 1
fi

LOG_DIR=$1
DAYS=$2

# Проверка существования директории
if [ ! -d "$LOG_DIR" ]; then
    echo "Ошибка: Директория $LOG_DIR не найдена"
    exit 1
fi

# Проверка что DAYS - это число
if ! [[ "$DAYS" =~ ^[0-9]+$ ]]; then
    echo "Ошибка: Количество дней должно быть числом"
    exit 1
fi

echo "Поиск .log файлов старше $DAYS дней в $LOG_DIR..."
echo ""

# Находим старые log файлы
OLD_FILES=$(find "$LOG_DIR" -name "*.log" -type f -mtime +$DAYS)

# Проверяем есть ли файлы
if [ -z "$OLD_FILES" ]; then
    echo "Старых log файлов не найдено"
    exit 0
fi

# Показываем найденные файлы
echo "Найденные файлы:"
echo "$OLD_FILES"
echo ""

# Считаем количество файлов
COUNT=$(echo "$OLD_FILES" | wc -l)
echo "Всего файлов: $COUNT"
echo ""

# Запрашиваем подтверждение
read -p "Удалить эти файлы? (y/n): " ANSWER

if [ "$ANSWER" = "y" ] || [ "$ANSWER" = "Y" ]; then
    echo "Удаление файлов..."
    echo "$OLD_FILES" | while read file; do
        rm -f "$file"
        echo "Удалён: $file"
    done
    echo "Готово!"
elif [ "$ANSWER" = "n" ] || [ "$ANSWER" = "N" ]; then
    echo "Отменено. Файлы не удалены."
else
    echo "Неверный ввод. Отменено."
    exit 1
fi
