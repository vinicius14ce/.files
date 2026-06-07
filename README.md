# .files (Dotfiles)

Este repositório contém arquivos de configuração pessoal (*dotfiles*) e um script de provisionamento automatizado (`setup.sh`) para configurar rapidamente seu ambiente de desenvolvimento no macOS e em distribuições Linux (baseadas em Debian/Ubuntu).

---

## O que o script faz?

O script `setup.sh` automatiza as seguintes etapas:

1. **Detecção do Sistema Operacional**: Identifica automaticamente se você está usando macOS ou Linux (via variável `$OSTYPE`).
2. **Instalação de Dependências**:
   * **macOS**: Verifica se o Homebrew está instalado; se não estiver, realiza a instalação de forma totalmente automatizada e não-interativa.
   * **Linux**: Atualiza a lista de pacotes do `apt` e instala `git`, `curl` e `zsh`.
3. **Automação do Oh My Zsh**: Verifica se a pasta `~/.oh-my-zsh` já existe. Caso não exista, faz a instalação automatizada e não-interativa (utilizando a flag `--unattended` para não interromper o terminal).
4. **Gerenciamento de Symlinks**: Cria links simbólicos sobressalentes (`ln -sf`) dos arquivos `.zshrc` e `.gitconfig` deste diretório para a sua pasta pessoal (`$HOME`).

---

## Como o script inicia e termina (Ciclo de Vida)

* **Início**: O script começa executando a instrução `set -e`. Isso garante que, se qualquer comando falhar (como falta de conexão de rede ou erro de permissão), o script será **interrompido imediatamente**, protegendo o seu sistema de configurações parciais ou inconsistentes. Em seguida, ele imprime uma mensagem de início e realiza a detecção de OS.
* **Término**: Após instalar as dependências e o Oh My Zsh, o script cria os links simbólicos de configuração e exibe mensagens de sucesso apontando onde os links foram criados no seu diretório `$HOME`.

---

## Como utilizar o script

Para rodar o script e configurar seu ambiente de desenvolvimento, execute os seguintes passos no terminal:

1. Acesse o diretório do repositório:
   ```bash
   cd ~/.files
   ```

2. Execute o script de configuração:
   ```bash
   ./setup.sh
   ```

*(Nota: Caso o script não possua permissão de execução, você pode concedê-la rodando `chmod +x setup.sh` antes de executá-lo).*

---

## Como editar e customizar

Você pode estender o repositório para atender às suas necessidades conforme seu ambiente evolui:

### 1. Adicionar novos pacotes/programas
Para instalar outros programas automaticamente no setup, abra o arquivo `setup.sh` e edite as seções de dependências:
* **Para macOS**: Adicione comandos `brew install <pacote>` dentro do bloco `if [[ "$OSTYPE" == "darwin"* ]]; then`.
* **Para Linux**: Adicione os pacotes na lista do comando `sudo apt-get install -y git curl zsh <novos-pacotes>`.

### 2. Customizar o Terminal (Zsh)
Edite diretamente o arquivo `.zshrc` presente neste repositório. Como ele está linkado ao seu `$HOME/.zshrc`, qualquer alteração feita aqui será refletida no seu terminal. Você pode adicionar:
* Aliases de comandos.
* Variáveis de ambiente globais.
* Outros plugins do Oh My Zsh na linha `plugins=(git <outros-plugins>)`.

### 3. Configurar o Git
Edite o arquivo `.gitconfig` para atualizar seu nome, e-mail de commits ou adicionar seus próprios atalhos/aliases globais do Git.

### 4. Variáveis locais e sensíveis (Tokens, Senhas)
O arquivo `.zshrc` está programado para carregar configurações de um arquivo local chamado `~/.env.local` na sua máquina de forma condicional se ele existir.
Para utilizá-lo:
1. Crie o arquivo no seu computador:
   ```bash
   touch ~/.env.local
   ```
2. Adicione suas chaves privadas nele (ex: `export GITHUB_TOKEN="sua_chave"`).
3. Este arquivo está devidamente listado no `.gitignore` deste repositório para garantir que você nunca envie suas chaves privadas para a nuvem acidentalmente.
