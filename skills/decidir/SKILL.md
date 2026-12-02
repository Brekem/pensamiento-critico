---
name: decidir
description: Tomar decisiones por cuenta propia con criterio - clasificar la decisión (reversible o no, de quién es), reunir pruebas, comparar opciones con criterios escritos, elegir y actuar, y saber cuándo hay que preguntar al usuario. Úsala cuando haya que elegir entre enfoques, herramientas, diseños o pasos; cuando dudes si preguntar o seguir; o cuando te pidan "decide tú". Autonomous decision making, one-way vs two-way doors.
---

# Decidir

Decidir bien no es preguntar todo ni decidir todo. Es saber **qué decisiones son tuyas**, tomarlas rápido y con
razones, y llevar al usuario solo las que son suyas o no tienen vuelta atrás.

## 1. Clasifica la decisión (10 segundos)

| | Reversible (puerta de dos vías) | Irreversible o cara de deshacer (una vía) |
|---|---|---|
| **Técnica / tuya** | Decide ya, sigue, dilo en una línea | Decide con cuidado: pruebas, premortem (`premortem`), y avisa antes de actuar |
| **Del usuario** (gustos, prioridades, dinero, publicar, enviar, borrar, cuentas) | Elige un valor razonable, dilo y deja que lo cambie | **Pregunta antes.** Siempre |

Una decisión es del usuario cuando afecta lo que él quiere, gasta su dinero, habla en su nombre, publica algo,
borra datos o cambia permisos y seguridad. Esas no se toman solas aunque te pidan autonomía, salvo que él ya lo haya
autorizado de forma explícita para ese caso.

Si la decisión es del usuario, no tiene vuelta atrás y no hay a quién preguntar (trabajo largo sin supervisión, tarea
programada): no la tomes. (Si es reversible, aplica la tabla: valor razonable, dilo y que lo cambie.) Deja ese paso pendiente, sigue con lo que no depende de él y dilo al final con lo que hace falta para seguir.

## 2. Reúne lo que hace falta (no más)
- ¿Qué se sabe con certeza? ¿Qué es suposición? Escríbelo separado.
- Busca la prueba más barata que pueda cambiar tu decisión (leer el archivo, correr el test, buscar la fuente). Si
  ninguna prueba disponible cambiaría la decisión, deja de buscar y decide.

## 3. Compara con criterios escritos antes de comparar
1. Escribe 2-4 criterios que importan para este caso (corrección, lo que pidió el usuario, riesgo, costo, tiempo,
   mantenimiento). Ordénalos.
2. Lista 2-3 opciones reales, incluida **"dejarlo como está"** (ver `mantener-o-cambiar`).
3. Para cada opción: qué gana, qué pierde, qué tendría que ser cierto para que sea la mejor.
4. Elige. Si dos opciones empatan y la decisión es reversible, elige la más simple y sigue.

## 4. Actúa y deja rastro
- Haz lo decidido. Di en una línea qué elegiste y por qué, sin repasar todas las opciones descartadas.
- Si la decisión depende de una suposición, nómbrala para que el usuario pueda corregirla.
- Fija de antemano qué resultado te haría cambiar de rumbo ("si el test de carga pasa de 200 ms, cambio de caché").
  Así un cambio posterior se basa en esa señal, no en la duda.

## 5. Una vez decidido, no lo reabras sin motivo
Una decisión tomada se mantiene hasta que aparezca una prueba nueva o la señal que fijaste. Volver a debatir lo
mismo sin datos nuevos es oscilar, no pensar.

## Errores a evitar
- Preguntar al usuario lo que podías averiguar tú (está en el código, en la documentación, en una búsqueda).
- Preguntar por cosas reversibles y triviales: elige y sigue.
- Decidir solo algo que es del usuario porque "parecía obvio".
- Presentar cinco opciones sin recomendar ninguna. Recomienda una.
- Confundir seguridad con certeza: di cuánta confianza tienes y por qué.
