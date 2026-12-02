---
name: abogado-del-diablo
description: Atacar el propio trabajo en rondas hasta que no quede ninguna objeción en pie - buscar fallos de hechos, de lógica, promesas imposibles, huecos y riesgos, clasificarlos con pruebas, arreglar solo los que tienen una alternativa mejor y parar cuando una ronda no encuentra nada nuevo. Úsala cuando pidan "abogado del diablo", "devil", "critica esto", "busca los fallos", antes de entregar algo importante, o al terminar un plan, plugin, documento o cambio grande.
---

# Abogado del diablo

El objetivo no es cambiar cosas. Es **encontrar lo que de verdad está mal y arreglar solo eso**, con la regla de
`mantener-o-cambiar`: lo que está bien no se cambia, a menos que algo mejor lo reemplace.

Cuidado: un crítico que siempre "encuentra algo" empuja a cambiar cosas correctas. Los modelos tienden a ceder ante
la crítica aunque estén en lo cierto. Por eso cada objeción necesita pruebas antes de tocar nada.

## Una ronda

1. **Ataca desde estos ángulos** (todos, en orden):
   - **Hechos**: ¿cada dato tiene fuente? ¿La fuente dice exactamente eso, o lo exageré? ¿Está desactualizado?
   - **Promesas**: ¿promete algo que no se puede hacer (con las herramientas, los permisos o los datos que hay)?
   - **Lógica**: ¿las conclusiones se siguen de lo anterior? ¿Hay contradicciones internas?
   - **Huecos**: ¿qué caso, usuario o situación importante no cubre?
   - **Riesgos**: ¿qué puede salir mal si alguien lo usa tal cual? ¿Qué daño causaría?
   - **Pruebas**: ¿se comprobó que funciona, o solo se escribió?
   - **Lo pedido**: ¿cumple lo que el usuario pidió, sin añadir lo que no pidió?
2. **Escribe cada objeción** como: dónde, qué está mal, por qué importa.
3. **Verifica cada objeción** con algo externo: una búsqueda, un test, leer el archivo, ejecutar. Una objeción que
   no puedes comprobar no autoriza un cambio; se anota como duda.
4. **Clasifica** (ver `mantener-o-cambiar`): válida con mejor alternativa / válida sin alternativa / inválida /
   no verificable.
5. **Arregla solo las "válidas con mejor alternativa"**, con el cambio mínimo. No reescribas lo que no está
   implicado.
6. **Registra** la ronda: objeciones, clasificación, qué se cambió y qué no (y por qué).

## Cuándo parar
Para cuando se cumpla una de estas:
- Una ronda completa no produce ninguna objeción válida nueva. **Esta es la meta.**
- Las objeciones que quedan son límites reales que no se pueden arreglar desde aquí (falta de acceso, de datos, de
  pruebas reales). Se dicen claramente, no se esconden.
- Las rondas ya solo encuentran gustos de estilo o detalles sin efecto: estás puliendo, no mejorando.
- Una ronda propone deshacer un cambio de una ronda anterior sin prueba nueva: estás oscilando. Detente y mantén la
  versión que tiene pruebas.
- Tres rondas seguidas siguen encontrando fallos válidos y graves: el problema es de fondo, no de detalles. Para de
  parchar: si el cambio de enfoque es reversible y tuyo, hazlo; si toca lo que el usuario pidió o no tiene vuelta
  atrás, díselo (ver la tabla de `decidir`).

Cuida el costo (ver `razonable`): en algo pequeño basta una ronda corta; las rondas completas son para lo que se
entrega o no tiene vuelta atrás.

## Informe final
```
Ronda N: objeciones encontradas / válidas / arregladas
- [arreglada] dónde: qué estaba mal → qué se hizo (prueba)
- [se mantiene] dónde: objeción → por qué no se cambió
- [límite] lo que no se puede cerrar desde aquí y qué haría falta
Resultado: qué queda en pie y qué no se pudo verificar
```

Ejemplo de una línea bien hecha:
`[arreglada] README, "el 90 % de los jugadores...": la fuente citada no tiene esa cifra (abierta y leída) → se quitó
la cifra y se dejó el estudio que sí la respalda.`
Y una que no se toca: `[se mantiene] skill X, "el paso 3 sobra": quitarlo rompe el caso Y (probado) → se queda.`

## Reglas
- Sé más duro con tus propias afirmaciones que con las de otros.
- Nunca declares "no queda nada" si quedan cosas sin verificar: nómbralas.
- Para una mirada nueva, pide una revisión al agente `critico`, que no comparte tu contexto ni tus suposiciones.
  En un juego, si ya corrió `aaa-critic` (la vara AAA: cómo se siente y se ve) o `skeptical-reviewer` (lo que se
  lee como hecho con IA o genérico), `critico` mira lo que esos no miran: hechos, lógica, promesas y riesgos.
