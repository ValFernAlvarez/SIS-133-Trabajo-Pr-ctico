# 8.- Crear los siguientes usuarios y grupos.
# ---- CREACIÓN DE GRUPOS ----
# Cada grupo representa un área de la empresa o proyecto.
sudo groupadd dev
sudo groupadd design
sudo groupadd IA

# ---- CREACIÓN DE USUARIOS ----
# Creo los usuarios con su carpeta home y shell bash.
sudo useradd -m -s /bin/bash juanx
sudo useradd -m -s /bin/bash maria12
sudo useradd -m -s /bin/bash robert0
sudo useradd -m -s /bin/bash jose9
sudo useradd -m -s /bin/bash arkan1
sudo useradd -m -s /bin/bash hopeX
sudo useradd -m -s /bin/bash julia20
sudo useradd -m -s /bin/bash s4m
sudo useradd -m -s /bin/bash gr1c1a

# ---- ASIGNACIÓN DE GRUPOS ----
# Voy añadiendo cada usuario al grupo correspondiente.
sudo usermod -aG dev juanx
sudo usermod -aG dev maria12
sudo usermod -aG design robert0
sudo usermod -aG design jose9
sudo usermod -aG design arkan1
sudo usermod -aG IA hopeX
sudo usermod -aG IA julia20
sudo usermod -aG IA s4m
sudo usermod -aG IA gr1c1a

echo "Usuarios y grupos creados correctamente :)"