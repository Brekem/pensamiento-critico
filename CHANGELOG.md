# Changelog

## 0.4.0 (2026-12-02)
Decisiones del dueño sobre los choques entre los tres plugins (pensamiento-critico, AAA, handcrafted):
- `sugerir`: sin número fijo de sugerencias (antes 3-5): las que valgan la pena, sin rellenar. Chocaba con
  `features-researcher` (5-8).
- `razonable` §5: terminar y marcar terminado sigue igual, pero arreglar lo que sale de una auditoría ya no espera
  otra vuelta (empieza por el hueco 1); lo que cuesta dinero, descargas o cuentas sigue pidiendo OK. Chocaba con
  `build-aaa`, `aaa-audit` y `slop-audit`.
- `abogado-del-diablo`: dice qué mira `critico` cuando ya corrió `aaa-critic` o `skeptical-reviewer`.
- Se queda igual: `sugerir` sigue respetando un "nada de features" que declare el proyecto (eso lo decide el
  usuario, no el plugin).

## 0.3.1 (2026-12-02)
Ronda de abogado del diablo sobre las 7 skills (más una revisión del agente `critico`):
- `razonable`: si no se puede medir el límite, usar un sustituto contable (pasos, intentos); si el usuario pidió
  trabajar seguido, eso manda; el umbral de conversación larga ya no es un número fijo de tokens (300k no cabe en
  ventanas de 200k y Claude no siempre ve el uso); "esperando algo" para solo eso, no todo.
- `decidir`: qué hacer con una decisión del usuario sin vuelta atrás cuando no hay a quién preguntar (dejarla
  pendiente y seguir); las reversibles siguen la tabla.
- `verificar`: el caso negativo solo cuando la verificación es la única defensa, y en una copia, nunca en datos reales.
- `abogado-del-diablo`: tres rondas con fallos graves = problema de fondo; quién decide el cambio de enfoque; costo
  proporcional; ejemplo de informe. `/devil` usa todas las reglas de parada de la skill.
- `sugerir`: se activa al terminar una tarea grande, no cada tarea.
- Fuentes: premortem con su fuente primaria (HBR 2007); premortem aclara que "complacencia" no viene de Kahneman.
- Se dejó igual (comprobado): las cifras de SycEval (43,52 % / 14,66 %, citas con más regresión), FlipFlop, Huang et
  al., Kim y Khashabi; `mantener-o-cambiar` y el agente `critico`.

## 0.3.0
- Nueva skill `razonable`: saber cuándo parar y cuánto esfuerzo vale una tarea (límite antes de empezar, camino de
  prueba más corto, juntar cambios, costo de una conversación larga, reglas para parar y cerrar bien). Claude decide solo cuando una version esta terminada (buena, decente,
  cumple el estandar) y deja apuntado como subirla; las mejoras van en vueltas aparte con pausas que decide el usuario.

## 0.2.0
- Nueva skill `sugerir`: sugiere mejoras por iniciativa propia según lo que ve en el proyecto y lo que encuentra en
  la web, con fuentes, costo y riesgo; pasa por `mantener-o-cambiar` y no cambia nada hasta que el usuario decida.
- `CLAUDE.md.ejemplo` con la regla de sugerir.

## 0.1.0
- Primera versión: skills `mantener-o-cambiar`, `decidir`, `abogado-del-diablo`, `premortem` y `verificar`; agente
  `critico`; comando `/devil`; bloque `CLAUDE.md.ejemplo`; validador y CI.
- Revisado con dos rondas de abogado del diablo antes de publicar: alcance de la regla (no bloquea lo que pide el
  usuario), comprobar también las citas que trae la otra persona (SycEval), afirmaciones sobre autocorrección
  ajustadas a lo que dicen los estudios, condición de parada sin contradicción, validador sin acentos para Windows
  PowerShell 5.1 y que ahora revisa también las menciones a skills de una sola palabra.
