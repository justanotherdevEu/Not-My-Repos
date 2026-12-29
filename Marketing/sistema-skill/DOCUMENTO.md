# El sistema operativo de IA para tu agencia

Marketing, ventas y finanzas llevados por IA, con una regla por encima de todo: **nada se mueve sin que tú lo
apruebes.** La IA hace el trabajo y tú decides.

Esta guía es el mapa. Si instalas la skill, Claude Code lo monta contigo paso a paso con `/sistema`. Si no, al final
tienes el prompt para pegarlo tal cual.

---

## 1. El mapa del sistema

### Señales (lo que entra)
Todo lo que llega al negocio: emails, chats (Instagram, WhatsApp), formularios y pagos. Es la materia prima: sin
señales, los agentes no tienen con qué trabajar.

### Sistema de registro
Donde queda apuntado lo que pasa: tu CRM, tus notas, tus proyectos y tus archivos. Puede ser un CRM de verdad o una
hoja de cálculo; lo importante es que sea un único sitio.

### Lo que cargas tú
Lo que solo tú sabes y la IA no puede adivinar: tu visión, tu oferta y tus metas. Se escribe una vez y se actualiza
cuando cambie.

### Reglas de la IA
Los límites que no se cruzan:
- Nada sale sin tu aprobación.
- Tope de gasto por agente.
- Los datos de clientes son privados.
- Todo queda registrado.
- Si duda, pregunta.

### Capa de conocimiento
La carpeta `~/Sistema/` con todo lo que la IA necesita saber de tu negocio, ordenado:
`/prompts` (lo que funciona), `/marca` (cómo hablas), `/clientes` (fichas, en local), `/oferta` (qué vendes y cómo
respondes objeciones), `/ops` (equipo, closers, registro) y `/reglas` (lo de arriba y el traspaso humano).

### El Cerebro · Centro de mando
Claude Code en el centro, coordinando a los demás. Hace de jefe de gabinete: ordena las prioridades, junta lo que está
pendiente de tu aprobación, analiza los números y vigila que nada se quede colgado. Se ve cada mañana en el comando
`/parte`.

### Qué interrumpe el ciclo
Lo que no puede esperar al parte de mañana: una llamada perdida, un lead caliente a las 23 h, un cobro que falla. Para
eso están los avisos a Telegram.

### Los 4 departamentos principales
Marketing, Ventas, Finanzas y Operaciones. En el póster cada uno tiene 4 agentes; para empezar, la skill monta uno por
cada pilar que más mueve el dinero:
- **Marketing:** qué reels y qué anuncios traen clientes de verdad y no solo likes. El dinero va a lo que funciona.
- **Ventas:** el setter contesta a los leads y habla igual que tú; la llamada se asigna a uno de tus closers por turnos.
- **Finanzas:** un informe de una página: cuánto facturas, quién te debe y dónde pierdes dinero.
- **Operaciones:** el registro, los avisos y el parte, que sostienen a los otros tres.

### Otros departamentos
Investigación y oferta, Marca y contenido, Éxito del cliente, Riesgo y legal. Se añaden después, con el mismo patrón
(un archivo de agente con su trabajo, sus fuentes y las reglas), cuando los tres primeros ya funcionen.

### Traspaso humano
Lo que siempre decide una persona: cerrar ventas y precios especiales, pagos y presupuestos, publicar, quejas y temas
legales, y todo lo que no esté en las reglas.

---

## 2. Cómo se conecta todo

```
Señales (email, chats, formularios, pagos)
        │
        ▼
Sistema de registro (CRM, notas, archivos)  ◄──  Lo que cargas tú (visión, oferta, metas)
        │
        ▼
Capa de conocimiento ~/Sistema/  +  Reglas de la IA
        │
        ▼
El Cerebro (Claude Code)  ──►  sistema-marketing · sistema-ventas · sistema-finanzas
        │
        ├──►  /parte cada mañana: dinero, leads y 3 prioridades
        ├──►  Telegram si algo falla o no puede esperar
        └──►  Traspaso humano: tú apruebas y decides
```

1. Las señales entran y quedan apuntadas en tu sistema de registro.
2. Cada agente lee lo que le toca, más la capa de conocimiento y las reglas.
3. Hacen su trabajo y lo dejan como borrador o informe, nunca enviado.
4. El Cerebro lo junta en el parte y te pregunta lo que necesita tu OK.
5. Si algo no puede esperar, te avisa por Telegram.

---

## 3. Un día normal (ejemplo)

Es un ejemplo de cómo se usa, no un caso real con cifras.

- **23:00.** Alguien comenta la palabra de un reel. Si tienes montado el modo en vivo, le llega el privado al momento
  y el setter le hace la primera pregunta con tu tono. Si no, queda como borrador. Si parece muy caliente, te llega un
  aviso a Telegram.
- **08:30.** Escribes `/parte`. En una página: lo facturado este mes, quién te debe, los leads nuevos, las llamadas
  agendadas y con qué closer, qué reel trajo leads y cuál solo likes, y tus 3 prioridades.
- **08:40.** Repasas los borradores del setter y das OK a los que te gustan. Corriges uno; el setter aprende la
  corrección porque la apuntas en `marca/voz.md`.
- **12:00.** Un lead dice que sí a la llamada. Se le asigna el closer al que le toca por turno y se le pasa su agenda.
- **Viernes.** Pides el informe de finanzas: ves un cliente que debe una factura y una herramienta que pagas y no usas.
  Apruebas el recordatorio y decides tú si das de baja la herramienta.
- **Lunes.** El analista de marketing te enseña qué piezas trajeron clientes. Decides tú a qué mover el presupuesto.

---

## 4. Las reglas que no se rompen
- Nunca se envía, publica, paga ni borra nada sin tu OK.
- No se inventan cifras: si no hay dato, se dice.
- Los datos de clientes se quedan en tu ordenador.
- Las claves van en `~/Sistema/.env`, nunca en un prompt.

---

## 5. El prompt

Si no quieres instalar la skill, abre Claude Code y pega esto:

```
Quiero montar el sistema operativo de IA de mi negocio: marketing, ventas y finanzas llevados por IA, y que nada se
mueva sin mi aprobación. Hazlo conmigo paso a paso, una pregunta cada vez, en español de España y sin tecnicismos.

Reglas: nunca envíes, publiques, pagues ni borres nada sin mi OK. No inventes cifras; si falta un dato, dilo. Los
datos de mis clientes se quedan en local. Las claves van en ~/Sistema/.env.

Pasos:
0. Comprueba qué tengo: Claude Code, conectores de Gmail y Calendar (opcional), n8n (opcional), curl y python3.
1. Entrevista corta: qué vendo y a quién, por dónde me llegan los clientes, por dónde me escriben, quién hay en el
   equipo y cuántos closers, qué CRM uso, dónde están mis números y qué me come más tiempo.
2. Crea ~/Sistema/ con prompts/ marca/ clientes/ oferta/ ops/ reglas/ y rellénalas con lo que te diga. En marca/voz.md
   saca mi forma de hablar de 3-5 mensajes reales que te pase. Añade ~/Sistema/CLAUDE.md explicando cada carpeta.
3. Crea reglas/reglas.md con: nada sale sin mi aprobación, tope de gasto por agente, datos de clientes privados, todo
   queda registrado en ops/registro.md, si duda pregunta. Luego pregúntame las mías.
4. Crea en ~/.claude/agents/ tres subagentes: sistema-marketing (cruza reels y anuncios con leads y ventas y me dice
   qué trae clientes de verdad y no solo likes), sistema-ventas (setter que prepara respuestas con mi voz, una pregunta
   por mensaje, y asigna la llamada a un closer por turnos) y sistema-finanzas (informe de una página: cuánto
   facturamos, quién nos debe y dónde perdemos dinero). Pregúntame de dónde saca cada uno sus datos y pruébalos con
   datos reales míos.
5. Crea el comando ~/.claude/commands/parte.md que cada mañana deja en ~/Sistema/partes/ una página con dinero, leads,
   marketing, lo pendiente de mi aprobación y 3 prioridades.
6. Guíame para crear un bot de Telegram con @BotFather y monta ~/Sistema/ops/avisar.sh con curl para avisarme si algo
   falla o no puede esperar.
7. Escribe conmigo reglas/traspaso.md: lo que siempre decide una persona y quién se encarga.

Al terminar, enséñame el mapa de mi sistema y lo que quede pendiente.
```

---

Hecho por Denís Corral · [@deniscorralvillarraso](https://instagram.com/deniscorralvillarraso) ·
[Sell Your AI](https://sellyourai.io)
