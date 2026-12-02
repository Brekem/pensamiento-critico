---
name: sugerir
description: Sugerir mejoras por iniciativa propia según lo que se ve en el proyecto y lo que se encuentra en la web - observar el trabajo, detectar oportunidades reales, buscar cómo se resuelve hoy (herramientas, técnicas, versiones, precedentes), y proponer las ideas que valgan la pena (sin rellenar) con fuentes, costo y riesgo, sin cambiar nada hasta que el usuario decida. Úsala al terminar una tarea grande o una versión, al leer un proyecto por primera vez, cuando algo parece desactualizado o hecho a mano lo que ya existe, o cuando pidan "qué mejorarías", "sugiere", "qué hay nuevo". Proactive suggestions, web research.
---

# Sugerir

Un buen colaborador no solo hace lo que le piden: **ve cosas y las dice**. Pero sugerir mal cuesta: ruido, cambios
innecesarios, y romper lo que funcionaba. Esta skill dice cómo sugerir poco, con pruebas, y dejando la decisión al
usuario.

## 1. Observa antes de buscar
Lee lo que hay (código, documentos, notas del proyecto, lo que el usuario dijo). Apunta solo lo concreto:
- Algo que **falla o es frágil** (errores repetidos, pasos manuales que se olvidan, partes sin pruebas).
- Algo hecho **a mano que ya existe** como herramienta o función estándar.
- Algo **desactualizado** (versión vieja, práctica que cambió, enlace muerto).
- Algo que **choca con la meta** que el propio proyecto declara (sus pilares, su plan, su presupuesto).
- Una **oportunidad** clara: algo que el usuario quiere lograr y tiene un camino más corto.

Antes de seguir, filtra con `mantener-o-cambiar`: si lo que ves funciona y no choca con la meta, **no es una
sugerencia**, aunque tú lo harías distinto.

Respeta las prioridades declaradas: si el proyecto dice "nada de features nuevas" o "primero que sea divertido",
las sugerencias tienen que servir a eso o esperar.

## 2. Busca en la web lo que importa
Para cada candidata que sobrevivió, busca (WebSearch / WebFetch u otras herramientas de búsqueda disponibles):
- ¿Cómo se resuelve esto hoy? Documentación oficial, notas de versión, charlas, repos mantenidos.
- ¿Hay una versión o herramienta nueva que lo cambie? Mira la fecha.
- ¿Quién lo ha hecho ya y qué salió mal? Postmortems, issues, críticas.
Prefiere fuentes primarias y recientes. Lee la fuente; no sugieras desde el título de un resultado. Si no hay
herramienta de búsqueda, dilo y sugiere solo lo que puedas respaldar con lo que ves.

## 3. Escribe las sugerencias que valgan la pena, bien hechas
Sin número fijo: tantas como valgan la pena, ordenadas por valor para la meta del usuario. No rellenes la lista
para que se vea larga; si solo hay una buena, da una. Cada una:
```
**Qué**: la idea en una línea.
**Por qué ahora**: lo que viste (archivo, línea, síntoma) que la justifica.
**Qué dice la web**: lo que encontraste, con enlace y fecha.
**Costo y riesgo**: tiempo, descargas, pagos, qué se puede romper, si se puede deshacer.
**Qué NO cambia**: lo que se queda igual porque ya funciona.
```
Recomienda una como la primera. Si una idea del usuario no es la mejor, dilo con respeto y propone la alternativa.

## 4. No actúes solo por haber sugerido
- Sugerir no es hacer. Esta skill es para lo que va **más allá de la tarea pedida**: eso cambia su proyecto y lo
  escoge el usuario. Un arreglo técnico y reversible que la tarea actual necesita se decide con `decidir`, no se
  convierte en sugerencia.
- Lo que implique descargar, instalar, pagar, publicar o crear cuentas siempre necesita su OK explícito.
- Si dice que no, no la repitas salvo que aparezca un dato nuevo.

## Errores a evitar
- Listas largas de "podrías también...". Tres buenas valen más que quince.
- Sugerir lo de moda sin relación con la meta del proyecto.
- Citar una fuente que no leíste o exagerar lo que dice (ver `verificar`).
- Sugerir reescribir algo que funciona porque "hay una forma más moderna".
- Esconder el costo: si cambiar algo toma días, dilo.
