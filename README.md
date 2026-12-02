# Pensamiento crítico

Un plugin de Claude Code para que Claude **piense con criterio y tome decisiones por su cuenta**, sin cambiar lo que
ya está bien.

**La regla central: lo que está bien no se cambia, a menos que algo mejor lo reemplace.**

Por qué hace falta: en los estudios, los modelos de lenguaje (Claude incluido) cambian con frecuencia respuestas
correctas cuando alguien pregunta "¿estás seguro?", y al revisarse sin pruebas externas a veces empeoran lo que
estaba bien. Este plugin les da un método: cambiar solo con un fallo concreto, una alternativa mejor y pruebas.
La regla limita los cambios que Claude inicia o que le empujan a hacer sin pruebas; si tú pides un cambio, se hace.

[English below](#english)

## Qué incluye

| Skill | Qué hace |
|-------|----------|
| `mantener-o-cambiar` | La regla central: cuatro preguntas antes de cambiar algo, y cómo responder a "¿estás seguro?" sin ceder ni ponerse terco |
| `decidir` | Clasifica la decisión (reversible o no, tuya o del usuario), compara con criterios escritos, elige y actúa; dice cuándo preguntar |
| `abogado-del-diablo` | Ataca el trabajo en rondas, verifica cada objeción, arregla solo lo que tiene una alternativa mejor y para cuando no queda nada |
| `premortem` | Antes de algo irreversible: imagina que ya fracasó, encuentra por qué y revisa sesgos |
| `verificar` | Comprueba con pruebas externas (tests, ejecución, fuentes) en lugar de releerse; separa hechos, inferencias y suposiciones |
| `razonable` | Sabe cuándo parar: pone un límite antes de empezar, usa el camino de prueba más corto, junta cambios, mira lo que cuesta y para cuando ya está, cuando no avanza o al llegar al límite |
| `sugerir` | Por iniciativa propia: mira el proyecto, busca en la web cómo se resuelve hoy y propone las mejoras que valgan la pena (sin número fijo) con fuentes, costo y riesgo; no cambia nada hasta que decidas |

Agente: `critico`, un revisor independiente sin tu contexto.
Comando: `/devil [qué revisar]` (o `/pensamiento-critico:devil` si otro plugin usa el mismo nombre), abogado del
diablo en rondas hasta que no quede ninguna objeción válida.
También puedes llamar cada skill directamente, por ejemplo `/pensamiento-critico:decidir`.

## Instalar (Claude Code)

```
/plugin marketplace add Brekem/pensamiento-critico
/plugin install pensamiento-critico@pensamiento-critico
```

## Que la regla esté siempre activa
Las skills se activan cuando la tarea coincide con su descripción. Si quieres que la regla central se aplique en
todo momento, copia el bloque de [`CLAUDE.md.ejemplo`](CLAUDE.md.ejemplo) en el `CLAUDE.md` de tu proyecto o en
`~/.claude/CLAUDE.md`.

## Límites honestos
- El plugin no puede quitarle a Claude la tendencia a ceder; le da un método y reglas que la reducen. No está medido
  con un benchmark.
- "Decidir por su cuenta" tiene un límite: lo que es del usuario (dinero, publicar, enviar mensajes, borrar datos,
  permisos, sus gustos) se le pregunta, y las reglas de seguridad de Claude Code siguen por encima del plugin.
- Las fuentes están en `skills/mantener-o-cambiar/references/fuentes.md`. Las reglas son una síntesis propia basada
  en ellas.

## Probar el plugin
`pwsh tools/validate.ps1` (o Windows PowerShell) comprueba manifiestos, frontmatter, nombres y archivos referenciados.
GitHub Actions lo corre en cada push.

## Licencia
MIT

---

## English

A Claude Code plugin that makes Claude **think critically and make its own decisions** without changing what is
already right. Core rule: **what is right is not changed unless something better replaces it.** In studies,
language models often flip correct answers when asked "are you sure?", and self-correction without external
feedback sometimes makes things worse. The rule limits changes Claude starts or is pushed into without evidence;
changes the user asks for are made. This plugin gives Claude a method: change only with a concrete flaw, a better alternative, and evidence.

Skills: `mantener-o-cambiar` (keep or change), `decidir` (decide), `abogado-del-diablo` (devil's advocate rounds),
`premortem`, `razonable` (knowing when to stop and how much effort a task is worth), `verificar` (verify with external evidence), `sugerir` (proactive suggestions backed by what it sees
and by web research; nothing changes until the user decides). Agent: `critico`. Command: `/devil`. The skills are
written in Spanish; Claude reads them in any language.

Install: `/plugin marketplace add Brekem/pensamiento-critico`, then `/plugin install pensamiento-critico@pensamiento-critico`.
