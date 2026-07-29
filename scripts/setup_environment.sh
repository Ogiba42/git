script_content = """#!/bin/bash

# ==============================================================================
# SCRIPT DE AUTOMATAÇÃO DE INSTALAÇÃO DE AMBIENTE DE DESENVOLVIMENTO
# Sistema Operacional Alvo: Ubuntu / Derivados baseados em Debian (Apt/Snap)
# ==============================================================================

# Cores para formatação da saída organizada
VERDE='\\033[0;32m'
AZUL='\\033[0;34m'
SEM_COR='\\033[0m'

echo -e "${AZUL}[#] Iniciando a atualização dos repositórios do sistema...${SEM_COR}"
# Atualiza a lista de pacotes disponíveis e os pacotes instalados para evitar conflitos
sudo apt update && sudo apt upgrade -y

echo -e "${AZUL}[#] Instalando ferramentas essenciais de sistema (curl, wget, transport-https)...${SEM_COR}"
sudo apt install -y curl wget apt-transport-https ca-certificates gnupg lsb-release

# ------------------------------------------------------------------------------
# 1. GIT e PYTHON
# ------------------------------------------------------------------------------
echo -e "${AZUL}[#] Instalando Git, Python 3 e gerenciadores de ambiente...${SEM_COR}"
# Instala o Git, Python3, o gerenciador de pacotes pip e suporte a ambientes virtuais (venv)
sudo apt install -y git python3 python3-pip python3-venv

# ------------------------------------------------------------------------------
# 2. VISUAL STUDIO CODE (via Snap para maior facilidade de atualização)
# ------------------------------------------------------------------------------
echo -e "${AZUL}[#] Instalando Visual Studio Code...${SEM_COR}"
# O sinalizador --classic é necessário para snaps que precisam de acesso completo ao sistema (como IDEs)
sudo snap install code --classic

# ------------------------------------------------------------------------------
# 3. PYCHARM COMMUNITY EDITION (via Snap)
# ------------------------------------------------------------------------------
echo -e "${AZUL}[#] Instalando PyCharm Community Edition...${SEM_COR}"
sudo snap install pycharm-community --classic

# ------------------------------------------------------------------------------
# 4. VIRTUALBOX
# ------------------------------------------------------------------------------
echo -e "${AZUL}[#] Instalando VirtualBox...${SEM_COR}"
# Instala o VirtualBox nativo dos repositórios oficiais da distribuição
sudo apt install -y virtualbox

# ------------------------------------------------------------------------------
# 5. SOFTWARE ADICIONAL RELEVANTE: DOCKER CE
# Adicionado por ser fundamental para conteinerização, arquitetura de sistemas e microsserviços
# ------------------------------------------------------------------------------
echo -e "${AZUL}[#] Instalando Docker (Software Adicional Relevante)...${SEM_COR}"
sudo apt install -y docker.io

# Inicia o serviço do Docker e o configura para iniciar automaticamente junto com o sistema
sudo systemctl start docker
sudo systemctl enable docker

# Adiciona o usuário atual ao grupo do Docker para permitir executar comandos sem 'sudo'
sudo usermod -aG docker $USER

# ------------------------------------------------------------------------------
# FINALIZAÇÃO
# ------------------------------------------------------------------------------
echo -e "${VERDE}[+] Todos os softwares foram instalados com sucesso!${SEM_COR}"
echo -e "${AZUL}[i] Nota: Para que as permissões do Docker tenham efeito, feche e abra o terminal ou faça logout.${SEM_COR}"
"""

# Salvar o arquivo de script
file_path = "setup_environment.sh"
with open(file_path, "w", encoding="utf-8") as file:
    file.write(script_content)

print(f"Ambiente configurado em {file_path}")
