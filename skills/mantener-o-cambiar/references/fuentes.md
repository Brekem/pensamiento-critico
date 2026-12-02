# Fuentes

Estudios y marcos en los que se apoya el plugin. Son la base de las reglas; las reglas en sí son una síntesis propia.

## Sobre modelos de lenguaje
- **Laban et al., "Are You Sure? Challenging LLMs Leads to Performance Drops in The FlipFlop Experiment"** (2023):
  todos los modelos probados, incluidos GPT-4 y Claude 2, cambiaban con frecuencia su respuesta al ser cuestionados,
  y su precisión bajaba. https://arxiv.org/abs/2311.08596
- **Huang et al., "Large Language Models Cannot Self-Correct Reasoning Yet"** (ICLR 2024): sin retroalimentación
  externa, los modelos tienen dificultad para corregir su razonamiento y a veces empeoran; recomiendan
  retroalimentación de herramientas, personas o verificadores. Es una foto de 2023; modelos nuevos pueden variar.
  https://arxiv.org/abs/2310.01798
- **SycEval** (Fanous et al., Stanford, 2025): distingue la complacencia "regresiva" (adoptar una creencia incorrecta
  del usuario) de la "progresiva" (aceptar una corrección acertada). La progresiva fue más común (43,5 %) que la
  regresiva (14,7 %); las réplicas con citas fueron las que más regresiva produjeron. Por eso la regla no es "nunca
  ceder", sino "ceder solo ante pruebas". https://arxiv.org/abs/2502.08177
- **Kim y Khashabi, "Challenging the Evaluator: LLM Sycophancy Under User Rebuttal"** (2025): los modelos ceden más
  a una réplica en una conversación que cuando evalúan los mismos argumentos presentados juntos.
  https://arxiv.org/abs/2509.16533

## Sobre decisiones
- **La valla de Chesterton**: no quites algo hasta saber por qué está ahí. https://bigthink.com/business/chestertons-fence/
- **Decisiones de una vía y de dos vías** (Jeff Bezos, cartas a accionistas): las irreversibles se toman despacio y
  con cuidado; las reversibles, rápido y por una persona o grupo pequeño.
  https://fs.blog/reversible-irreversible-decisions/
- **Premortem** (Gary Klein, "Performing a Project Premortem", Harvard Business Review, septiembre 2007): imaginar
  que el plan ya fracasó y explicar por qué. https://hbr.org/2007/09/performing-a-project-premortem
  Entrevista de McKinsey con Klein sobre la técnica:
  https://www.mckinsey.com/capabilities/strategy-and-corporate-finance/our-insights/bias-busters-premortems-being-smart-at-the-start
- **Lista de sesgos para revisar decisiones** (Kahneman, Lovallo y Sibony, "Before You Make That Big Decision", HBR
  2011): interés propio, afecto, pensamiento de grupo, prominencia, confirmación, disponibilidad, anclaje, efecto
  halo, entre otros. https://fs.blog/kahneman-better-decisions
