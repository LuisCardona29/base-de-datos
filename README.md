# Dumps de Gestión Documental

Este repositorio contiene **tres** archivos de respaldo para distintas bases de datos del proyecto _Gestión Documental_.  
_Fecha del paquete_: **2025-10-16**.

## Contenido

- `dump-Gestion_Documental_Mysql-202510012302.sql` — Dump de **MySQL**.
- `gestion_documental_pg.sql` — Dump de **PostgreSQL**.
- `Gestion_Documental_ServerMSQL.bak` — Backup de **SQL Server** (.bak).

> Nota: `*.bak` se maneja con **Git LFS** para evitar límites de tamaño y mantener el repo liviano.

## Cómo subir a GitHub (paso a paso)

1. **Instala Git y Git LFS** si no los tienes:
   ```bash
   # macOS (Homebrew)
   brew install git git-lfs
   git lfs install

   # Ubuntu/Debian
   sudo apt-get update && sudo apt-get install -y git git-lfs
   git lfs install

   # Windows (Chocolatey)
   choco install git git-lfs -y
   git lfs install
   ```

2. **Descomprime** este paquete (`gestion-documental-db-dumps.zip`) y entra a la carpeta:
   ```bash
   unzip gestion-documental-db-dumps.zip
   cd gestion-documental-db-dumps
   ```

3. **Inicializa el repositorio** y verifica que Git LFS esté activo para `*.bak` (ya viene configurado en `.gitattributes`):
   ```bash
   git init
   git lfs install
   git status
   ```

4. **Crea un repo vacío** en GitHub (desde la web) y copia su URL (por ejemplo: `git@github.com:usuario/gestion-documental-db-dumps.git` o `https://github.com/usuario/gestion-documental-db-dumps.git`).

5. **Agrega el remoto, commitea y empuja**:
   ```bash
   git add .
   git commit -m "Inicializa repo con dumps de Gestión Documental"
   git branch -M main
   git remote add origin <URL-de-tu-repo>
   git push -u origin main
   ```

> Si el `.bak` es muy grande y tienes problemas con el push, confirma que **Git LFS** está funcionando (`git lfs ls-files`) y que tu repo en GitHub tiene **Git LFS** habilitado.

## Verificación de integridad
A continuación tienes los **checksums** y **tamaños** de los archivos para verificar que la subida se hizo correctamente. Usa `shasum -a 256 <archivo>` o `Get-FileHash -Algorithm SHA256` en PowerShell para comparar.

---

| archivo                                        |   tamaño (MB) | sha256                                                           |
|:-----------------------------------------------|--------------:|:-----------------------------------------------------------------|
| dump-Gestion_Documental_Mysql-202510012302.sql |          0.17 | 1df029f9e43d8b9e74111a9b4aaf9b44436b4161a4be4887f96d0d18b553999d |
| gestion_documental_pg.sql                      |          0.16 | a1edb3b54b2befe20d2038e646e53e7eca5f163dcd193c314278f29e898b1f57 |
| Gestion_Documental_ServerMSQL.bak              |          5.36 | 12e97579befeabe8f47de08d521436ca47929e55ee76045b95e90de999642854 |
