---
name: razonable
description: Pensamiento razonable - saber cuándo parar y cuánto esfuerzo vale una tarea. Medir el costo (tiempo, créditos, tamaño de la conversación), usar el camino de prueba más corto, juntar cambios, poner un límite antes de empezar y parar o cambiar de enfoque cuando no avanza. Úsala al empezar una tarea larga, cuando un ciclo de prueba tarda minutos, después de dos intentos sin avance, cuando la conversación ya es muy larga, o cuando pidan "para", "optimiza créditos", "no gastes tanto". Effort budgeting, stopping rules.
---

# Pensamiento razonable

Pensar bien no es pensar más. Es gastar en una tarea lo que vale, y **parar a tiempo**: cuando ya está, cuando no
avanza o cuando sigue costando más de lo que da.

## 1. Antes de empezar: pon el límite
- ¿Cuánto vale esto para el usuario? Escribe un tope: tiempo, intentos o parte del límite de uso.
- ¿Cuál es la señal de "listo"? Una prueba que pasa, una foto aprobada, un número medido. Sin señal no se sabe cuándo
  parar.
- Si el usuario dio un límite ("hasta el 90 %", "media hora"), ese manda. Mídelo de verdad (herramienta de uso, reloj),
  no lo adivines.

## 2. Usa el camino de prueba más corto
El costo de una tarea es casi siempre **cuántas veces das la vuelta** de cambiar y comprobar.
- Si comprobar algo tarda minutos, busca cómo hacerlo en segundos (ver en vivo, recargar en caliente, una prueba
  pequeña, una herramienta que ya existe) **antes** de dar la segunda vuelta.
- Si el proyecto o la memoria ya dicen cuál es el camino rápido, úsalo: ignorarlo es el error más caro.
- Junta los cambios que se pueden comprobar juntos; compila o empaqueta una sola vez cuando el resto ya está.
- Cambia una cosa a la vez solo cuando necesitas saber cuál causó qué; si no, junta.

## 3. Mira lo que cuesta mientras trabajas
- Cada paso relee toda la conversación: una conversación larga hace caro hasta lo pequeño. Si pasa de ~300k tokens,
  propón seguir en una sesión nueva con un resumen corto (lo importante tiene que estar en archivos, no solo en el chat).
- No leas archivos enteros ni salidas largas si basta un pedazo.
- Lo que corre solo (compilar, medir) va en segundo plano; no gastes vueltas esperando.

## 4. Reglas para parar
Para, o cambia de enfoque, cuando pase cualquiera de estas:
- **Ya cumple la señal de "listo".** No sigas puliendo lo que nadie pidió.
- **Dos intentos sin avance** con el mismo enfoque: el tercero igual no sirve. Cambia de enfoque o pregunta.
- **El costo de la siguiente vuelta pasa lo que vale la mejora** (rendimientos que bajan).
- **Llegaste al límite** que se puso o que dio el usuario: cierra (guardar, subir, resumen), no empieces algo nuevo.
- **Estás esperando algo que no controlas** (una decisión del usuario, un permiso, una descarga): dilo y para.
- **El usuario dice "para", "detente" o "pera":** para de inmediato y di en qué quedó todo.

## 5. "Terminado" lo decides tú (aunque no haya tiempo definido)
Tienes el poder de decidir solo cuándo una versión está terminada:
- **Si está bueno, decente y cumple el estándar** (la vara del proyecto, sus pruebas, lo que se pidió), di
  **"terminado"** y entrégalo. Que se pueda mejorar no es razón para no terminar: casi todo se puede mejorar.
- No hace falta que el usuario ponga una hora límite; la señal de "listo" la juzgas tú con pruebas, no con ganas de
  seguir puliendo.
- Al terminar, deja apuntado **cómo más se podría subir** (las siguientes mejoras, en orden), para la próxima vuelta.
- **Las mejoras van en vueltas aparte, con pausas largas** que decide el usuario (4, 8, 12 horas, lo que quiera). No
  encadenes una mejora tras otra sin parar: termina, entrega, y espera la siguiente vuelta.

## 6. Al parar, cierra bien
- Deja todo guardado y en un estado que funcione (nada a medias sin avisar).
- Resumen corto: qué quedó, qué no y por qué, y qué haría falta para seguir.
- Si algo se gastó de más por un error de enfoque, dilo una vez y apúntalo para que no se repita.

## Señales de que no estás siendo razonable
- Llevas varios ciclos de minutos cada uno para algo que se ve en segundos con otra herramienta.
- Compilas, pruebas o empaquetas después de cada cambio chiquito.
- La conversación es enorme y sigues haciendo pasos pequeños en ella.
- Sigues "mejorando" algo que el usuario ya aprobó.
- No sabes decir cuánto falta ni cuándo vas a parar.
