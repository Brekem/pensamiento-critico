# Changelog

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
