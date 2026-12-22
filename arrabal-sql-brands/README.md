# Arrabal · SQL con datos de dos marcas
Bootcamp Data Analyst | Prácticas 01–06

## Objetivo
Aprender SQL sobre un extracto histórico de actividad de dos marcas del sector del juego online, con énfasis en calidad, agregación, comparación válida y lectura crítica de indicadores. No representa toda la población de jugadores ni permite diagnosticar adicción.

| Marca (brandid) | Filas | Cuentas distintas | Primera fecha | Última fecha |
|---|---:|---:|---|---|
| Heart Bingo (300) | 407970 | 1494 | 2021-07-21 | 2022-12-31 |
| Parimatch UK (2300) | 137518 | 506 | 2021-01-01 | 2022-12-31 |
| Total | 545488 | 2000 | 2021-01-01 | 2022-12-31 |

## Preparación
1. Descarga el repositorio en GitHub: Code > Download ZIP (o git clone URL_DEL_REPO).
2. Descomprime por separado el ZIP de datos facilitado por el docente; guarda el fichero **dps_2022_21_brandid_2300_301_for_candidates.parquet** dentro de data/.
3. Abre DBeaver, Database > New Database Connection, elige DuckDB. Introduce una ruta local persistente como **C:/bootcamp/arrabal-sql-brands/brands.duckdb**. Test Connection, Download (driver JDBC si lo pide), Finish.
4. Abre **00_carga/01_importar.sql** en SQL Editor asociado a la conexión DuckDB. Sustituye ambas rutas de ejemplo por la ruta absoluta de tu Parquet. Ejecuta las dos sentencias por separado.
5. Ejecuta 02_validar.sql, 03_modelo.sql, 04_validar_modelo.sql en ese orden. Refresca el navegador de tablas (F5). Si usas modo de commit manual, confirma la transacción.
6. Abre el README de cada práctica y copia o abre su ejercicios.sql. Ejecuta consultas individuales. Guarda solo las consultas y conclusiones agregadas, nunca filas de cuentas o bases de datos.
7. Si la tabla ya existe, evita cargar de nuevo. Para reiniciar, crea otra base local si es necesario.

No necesitas servidor, Python ni convertir a CSV. La conexión local DuckDB lee Parquet directamente.

## Recorrido de prácticas
| Bloque | Ejercicios | Competencia |
|---|---|---|
| 01 | E01–E06 | SELECT, DISTINCT, filtros, ordenación |
| 02 | E07–E12 | GROUP BY, HAVING, métricas y ratios |
| 03 | E13–E18 | CASE WHEN en SELECT, SUM y COUNT DISTINCT |
| 04 | E19–E24 | Granularidad, calidad, conciliación |
| 05 | E25–E30 | INNER, LEFT, FULL OUTER JOIN, cardinalidad |
| 06 | E31–E36 | CTE, ventanas y análisis temporal |

En cada bloque hay enunciados, pistas y un SQL con espacios de trabajo. Revisa [diccionario](docs/diccionario.md), [modelo](docs/modelo_y_metricas.md) y [reto grupal e individual](docs/reto.md).

## Datos y privacidad
El conjunto de datos no se distribuye con este repositorio. Usa únicamente el fichero original entregado por el docente si cuenta con autorización para su uso. No subas identificadores, datos individuales, Parquet, DuckDB, capturas que muestren cuentas ni CSV exportados. El fichero de exclusiones Git ayuda, pero no sustituye revisar git status antes de subir nada.

Documentación: [DuckDB en DBeaver](https://duckdb.org/docs/guides/sql_editors/dbeaver), [importación Parquet](https://duckdb.org/docs/guides/import/parquet_import), [editor SQL DBeaver](https://dbeaver.com/docs/dbeaver/SQL-Editor/).
