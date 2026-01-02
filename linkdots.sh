#!/usr/bin/env bash

set -euo pipefail

DOTFILES_DIR="$HOME/.dotfiles"

# Блок исключений - добавляйте или удаляйте файлы здесь
EXCLUDES=(
    "PACKAGES"
    "SETUP.txt"
    ".git"
    "linkdots.sh"
)

cd "$DOTFILES_DIR"

# Удаляем старые файлы/симлинки и создаем новые симлинки напрямую
find . -type f | while read -r file; do
    # Проверяем исключения
    should_exclude=false
    for exclude in "${EXCLUDES[@]}"; do
        if [[ "$file" == "./$exclude" ]] || [[ "$file" == "./$exclude/"* ]]; then
            should_exclude=true
            break
        fi
    done
    
    [ "$should_exclude" = true ] && continue
    
    # Получаем относительный путь
    relative_path="${file#./}"
    
    # Целевой путь в домашней директории
    target="$HOME/$relative_path"
    target_dir="$(dirname "$target")"
    
    # Создаем директорию если нужно
    [ ! -d "$target_dir" ] && mkdir -p "$target_dir"
    
    # Удаляем существующий файл/симлинк/директорию
    [ -e "$target" ] && rm -rf "$target"
    
    # Создаем симлинк
    ln -sf "$DOTFILES_DIR/$relative_path" "$target"
done
