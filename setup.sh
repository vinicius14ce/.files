#!/bin/bash

# 6. Robustez: Interrompe o script caso qualquer comando falhe
set -e

echo "=== Iniciando a configuração do ambiente de desenvolvimento ==="

# 1. Detecção de Sistema Operacional
if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "[OS] Sistema operacional detectado: macOS (Darwin)"
    
    # 2. Instalação de Dependências (macOS)
    if ! command -v brew >/dev/null 2>&1; then
        echo "[Dependências] Homebrew não encontrado. Instalando de forma não-interativa..."
        # Instalação não-interativa do Homebrew
        NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    else
        echo "[Dependências] Homebrew já está instalado."
    fi

elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "[OS] Sistema operacional detectado: Linux"
    
    # 2. Instalação de Dependências (Linux Debian/Ubuntu)
    echo "[Dependências] Atualizando apt e instalando git, curl, zsh..."
    sudo apt-get update
    sudo apt-get install -y git curl zsh
else
    echo "[Erro] Sistema operacional não suportado: $OSTYPE"
    exit 1
fi

# 3. Automação do Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "[Oh My Zsh] Instalando Oh My Zsh de forma não-interativa..."
    # A flag --unattended garante que o script não seja interativo (não tenta mudar o shell nem abrir o zsh)
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
else
    echo "[Oh My Zsh] Oh My Zsh já está instalado."
fi

# 4. Gerenciamento de Symlinks
# Determina o diretório absoluto onde este script está localizado
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "[Symlinks] Criando links simbólicos em $HOME..."
ln -sf "$SCRIPT_DIR/.zshrc" "$HOME/.zshrc"
ln -sf "$SCRIPT_DIR/.gitconfig" "$HOME/.gitconfig"

echo "[Symlinks] Links criados com sucesso:"
echo "  $HOME/.zshrc -> $SCRIPT_DIR/.zshrc"
echo "  $HOME/.gitconfig -> $SCRIPT_DIR/.gitconfig"

echo "=== Configuração do ambiente concluída com sucesso! ==="
