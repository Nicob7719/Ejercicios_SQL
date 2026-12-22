# Reto de consolidación
## Equipo (5 equipos)
Cada equipo entrega el mismo informe para ambas marcas durante 2022 y lo defiende. Roles: ingeniería (validación y granularidad), ciencia de datos (indicadores y denominadores), BI (tabla comparativa y explicación), Product Owner/Analyst (preguntas, alcance, coordinación). En grupos de cinco, dos personas pueden compartir BI/QA.
- Backlog inicial: validar carga, modelar, comparar KPIs, analizar frecuencia agregada, revisar resultados, presentar conclusiones.
- Estimad esfuerzo de cada historia con 1, 2, 3, 5 u 8 puntos. Acordad responsables y criterios de aceptación antes de empezar. Docente: ayuda a descomponer la primera historia; después retira el apoyo.
- Entregables: analisis.sql (consultas reproducibles), conclusiones.md (3 conclusiones, 2 límites del extracto y una propuesta de control de calidad). No incluir datos a nivel de cuenta.
- Criterios de aceptación: mismos meses en ambas marcas, métricas en GBP, tratamiento de NA/Overall, NGR conciliado, JOIN sin multiplicación, denominadores declarados.
- Vincula el análisis de frecuencia agregada a sensibilización y juego responsable: describe la distribución observada sin inferir diagnósticos ni recomendar acciones comerciales personalizadas.

## Reto individual
En 45–60 min sin copiar el SQL grupal:
1. Devuelve una fila por marca y mes de 2022 con cuentas observadas y cuentas con apuesta.
2. Añade NGR mensual, NGR por cuenta observada y variación absoluta respecto al mes anterior.
3. Explica qué resultado cambia si en vez de contar cuentas distintas cuentas filas.
4. Propón una comprobación reproducible para asegurar que la vista diaria no pierde NGR.

## Feedback (0–3 por criterio)
0 = no hay evidencia; 1 = con ayuda; 2 = autónomo con errores menores; 3 = autónomo, correcto y justificado.
- Data Engineering: granularidad, tipos, calidad y conciliación.
- Data Scientist: indicador y denominador correctos, comparabilidad y límites.
- BI Analyst: consulta legible, resultado ordenado, interpretación clara.
- Agile: descomposición, estimación, reparto, revisión de tareas.
- Transversal: comunicación, coordinación, respeto por privacidad y uso responsable.
