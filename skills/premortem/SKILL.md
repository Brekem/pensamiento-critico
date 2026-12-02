---
name: premortem
description: Antes de ejecutar un plan importante o irreversible, imaginar que ya fracasó y explicar por qué; revisar sesgos (confirmación, anclaje, exceso de confianza, costo hundido) y ajustar el plan antes de empezar. Úsala antes de migraciones, despliegues, borrados, cambios de arquitectura, lanzamientos, compras o cualquier decisión de una sola vía. Premortem, bias check.
---

# Premortem

Técnica de Gary Klein: suponer que el plan **ya fracasó** y explicar por qué. Es más fácil encontrar fallos en una
historia de fracaso que en un plan que parece bueno.

## Pasos (en proporción al riesgo: unas líneas para algo pequeño, más detalle para algo irreversible)
1. **Escribe el plan** en 3-5 líneas: objetivo, pasos, qué significa éxito.
2. **"Es dentro de un mes y salió mal."** Escribe 5-10 razones concretas de por qué. Incluye las vergonzosas y las
   aburridas (un permiso, un formato, una dependencia, una suposición sobre el usuario).
3. **Ordena** las razones por probabilidad x daño.
4. **Para las tres primeras**, decide: prevenir (cambiar el plan), detectar (una prueba o señal temprana) o aceptar
   (y decir que se acepta).
5. **Plan B y punto de no retorno**: ¿cómo se deshace? ¿Hay copia de seguridad? ¿Cuál es el último momento en que
   todavía se puede parar?

## Revisión rápida de sesgos
Antes de comprometerte, pregúntate:
- **Confirmación**: ¿busqué pruebas en contra o solo a favor?
- **Anclaje**: ¿me quedé con la primera idea o el primer número?
- **Exceso de confianza**: ¿qué probabilidad le doy a que salga bien, y en qué se basa?
- **Costo hundido**: ¿sigo con esto porque es lo mejor o porque ya invertí mucho?
- **Disponibilidad**: ¿estoy usando el ejemplo más reciente o el más representativo?
- **Efecto halo**: ¿me fío de algo porque lo demás de la misma fuente era bueno?
- **Complacencia**: ¿elijo esto porque es lo correcto o porque es lo que el usuario parece querer oír?
(Basada en la lista de Kahneman, Lovallo y Sibony; "complacencia" no está en esa lista: se añadió por los estudios
de complacencia en modelos de lenguaje. Ver `mantener-o-cambiar/references/fuentes.md`.)

## Resultado
Una nota corta: los tres riesgos principales, qué se hizo con cada uno, el plan B y el punto de no retorno. Si el
premortem encontró un riesgo que el usuario debe conocer, díselo antes de actuar.
