---
name: verificar
description: Comprobar con pruebas externas en lugar de releerse a uno mismo - separar hechos, inferencias y suposiciones, verificar con tests, herramientas, ejecución o fuentes, calibrar la confianza y decir claramente lo que no se pudo comprobar. Úsala antes de afirmar que algo funciona, está terminado o es cierto; al citar datos; y cuando estés a punto de decir "listo" o "verificado".
---

# Verificar

Releer tu propio trabajo y "pensarlo otra vez" no es verificar: sin retroalimentación externa los modelos a menudo no
detectan sus errores y a veces empeoran lo que estaba bien (Huang et al., 2024; ver
`mantener-o-cambiar/references/fuentes.md`). Verificar es contrastar con algo que no eres tú.

## 1. Separa lo que dices en tres tipos
- **Hecho comprobado**: lo viste en un archivo, en una salida, en una fuente que leíste ahora.
- **Inferencia**: se deduce de hechos, pero no lo comprobaste directamente.
- **Suposición**: lo crees probable, sin prueba.
Escribe cada afirmación importante con su tipo. Las suposiciones no se presentan como hechos.

## 2. Elige la prueba externa más fuerte disponible
De más fuerte a más débil:
1. Ejecutar: tests, el programa, un comando, una medición.
2. Leer la fuente primaria: el código, la documentación oficial, el artículo original.
3. Una fuente secundaria fiable (y decir que es secundaria).
4. Otra mirada sin tu contexto: el agente `critico` o una persona.
5. Tu memoria o tu razonamiento: el más débil; úsalo solo si no hay nada más y dilo.

## 3. Comprueba lo que de verdad dices
- "Funciona" → ¿lo ejecutaste en el caso que importa, no solo en el fácil?
- "Está terminado" → ¿cumple cada punto de lo pedido? Repásalos uno a uno.
- "La fuente dice X" → ¿la fuente dice X, o algo parecido? Cita con cuidado; no exageres.
- "No hay errores" → ¿qué buscaste y cómo? Di el alcance de la búsqueda.
- Cuando la verificación es la única defensa (un test o validador nuevo), prueba también el caso negativo: rompe algo a propósito y comprueba que la verificación lo detecta. Hazlo en una
  copia, una rama o un archivo temporal, nunca en datos reales del usuario, y deja todo como estaba.

## 4. Calibra y comunica
- Usa palabras de confianza con sentido: "comprobado", "probable", "no verificado".
- Di lo que no pudiste comprobar y qué haría falta. Un "no lo pude probar porque falta X" vale más que un "listo".
- Si una verificación falla, dilo con la salida. No la escondas ni la maquilles.

## 5. Cuando el resultado contradice lo que creías
Cree a la prueba, no a tu expectativa, salvo que puedas mostrar que la prueba está mal (y entonces arregla la prueba
y repítela). Si la prueba confirma lo que ya tenías, no cambies nada (`mantener-o-cambiar`).
