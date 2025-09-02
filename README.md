# GIS Stack com Docker Compose

Este repositório contém uma stack completa para gerenciamento de dados geoespaciais, incluindo:

- **PostGIS**: Banco de dados espacial baseado em PostgreSQL.  
- **GeoServer**: Publicação e gerenciamento de camadas geoespaciais.  
- **GeoNetwork**: Catálogo de metadados geográficos.  
- **MapStore2**: Cliente web para mapas interativos.  
- **Keycloak**: Autenticação e controle de acesso centralizado.

---

## 🚀 Como usar

1. Clone o repositório e acesse a pasta:
   ```bash
   git clone https://github.com/seuusuario/gis-stack.git
   cd gis-stack
   ```

2. Suba os containers:
   ```bash
   docker compose up -d
   ```

3. Acesse os serviços:
   - **GeoServer** → [http://localhost:8080/geoserver](http://localhost:8080/geoserver)  
     *Usuário*: `admin` | *Senha*: `admin`  
   - **GeoNetwork** → [http://localhost:8081/geonetwork](http://localhost:8081/geonetwork)  
     *Usuário*: `admin` | *Senha*: `admin`  
   - **MapStore2** → [http://localhost:8082](http://localhost:8082)  
   - **Keycloak** → [http://localhost:8083](http://localhost:8083)  
     *Usuário*: `admin` | *Senha*: `admin`

---

## 📂 Estrutura

- `docker-compose.yml` → Definição dos serviços  
- `db/init.sql` → Criação de bancos para GeoNetwork e Keycloak e criação de roles e extensões  

Volumes persistem dados de cada serviço.

---

## 🛠️ Notas

- Troque as senhas padrão antes de usar em produção.  
- Para resetar completamente o ambiente (cuidado: apaga dados):
  ```bash
  docker compose down -v
  ```

---

## 📜 Licença

Este projeto é distribuído sob a licença MIT.
