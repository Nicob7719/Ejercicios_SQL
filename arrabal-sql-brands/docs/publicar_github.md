# Publicación en GitHub
Crea un repositorio nuevo vacío sin README desde GitHub, por ejemplo arrabal-sql-brands. Si quieres usar GitHub Desktop, File > Add Local Repository y selecciona la carpeta descomprimida, inicialízala si procede y publica. No adjuntes el archivo de datos.

Con Git Bash, desde la raíz descomprimida:

    git init -b main
    git add .
    git status
    git diff --cached --stat
    git commit -m "Material de prácticas SQL Arrabal"
    git remote add origin https://github.com/TU_USUARIO/arrabal-sql-brands.git
    git push -u origin main

Revisa los archivos staged antes del commit. Comprueba que data/ solo contiene README.md y que no existe ninguna base de datos ni exportación. El repositorio excluye datos, pero el titular de los datos debe autorizar también su distribución privada al alumnado.
