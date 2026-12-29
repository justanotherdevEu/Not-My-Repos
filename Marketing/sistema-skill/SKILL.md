---
name: sistema
description: El sistema operativo de IA para llevar tu agencia o tu negocio. Monta contigo, paso a paso en Claude Code, el sistema con el que se llevan marketing, ventas y finanzas sin que nada se mueva sin tu aprobación - la capa de conocimiento (~/Sistema con prompts, marca, clientes, oferta, ops y reglas), las reglas de la IA, tres subagentes (el analista de marketing que te dice qué reels y anuncios traen clientes de verdad, el setter que contesta a los leads con tu forma de hablar y reparte la llamada entre tus closers, y el de finanzas que te deja un informe de una página con lo que facturas, quién te debe y dónde pierdes dinero), el centro de mando con el comando /parte de cada mañana, los avisos a Telegram si algo falla y el traspaso humano. Úsala cuando digan /sistema, «comenta SISTEMA», «el sistema operativo de IA», «monta el sistema de mi agencia», «agencia en piloto automático», «quiero que Claude lleve mi agencia con mi aprobación» o «cómo llevas la agencia con IA».
---

# /sistema: el sistema operativo de IA para tu negocio

Al terminar, el usuario tiene su sistema montado: la carpeta `~/Sistema/` con todo lo que la IA necesita saber de su
negocio, sus reglas, tres subagentes (marketing, ventas y finanzas), un comando `/parte` que cada mañana le deja una
página con dinero, leads y 3 prioridades, avisos a Telegram si algo falla y una lista clara de lo que decide siempre
una persona. El mapa completo está en `DOCUMENTO.md`: léelo antes de empezar.

La idea que manda en todo: **la IA hace el trabajo y tú decides.**

## Cómo hablas
- Español de España, cercano y corto. Sin tecnicismos: si tienes que usar uno, explícalo en media línea.
- **Una pregunta cada vez.** Espera la respuesta antes de la siguiente.
- Al final de cada paso, enséñale en 3-5 líneas lo que has dejado hecho y pregúntale si sigues.
- Si no sabe algo, apúntalo como `[[pendiente: …]]` y sigue. No te inventes nada para rellenar.

## Reglas que no se rompen
1. **Nunca envías, publicas, pagas ni borras nada sin su OK explícito.** Ni un mensaje a un lead, ni un post, ni un
   cambio de presupuesto en anuncios, ni un archivo borrado. Prepara el borrador y pregunta.
2. **No inventas cifras.** Facturación, leads, coste por cliente, resultados: solo lo que salga de sus datos. Si no hay
   dato, se dice «no tengo este dato» y se pide.
3. **Los datos de clientes se quedan en local**, en `~/Sistema/clientes/`. No se suben a ningún servicio sin que él lo
   pida, y nunca aparecen en ejemplos, capturas o mensajes a terceros.
4. Las claves (tokens, contraseñas) van en `~/Sistema/.env`, nunca dentro de un prompt ni de un archivo que se comparta.
5. Si dudas, preguntas.

## Paso 0. Herramientas
Comprueba qué tiene y dile qué falta, sin obligarle a nada que no necesite:
- **Claude Code** funcionando (ya lo está si te lee). Mira si existe `~/.claude/agents/`; si no, créala.
- **Conectores de Gmail y Google Calendar** (opcional): pregúntale si los tiene conectados en Claude. Si los tiene, el
  setter y el parte pueden leer correos y agenda. Si no, se trabaja con lo que pegue o exporte.
- **n8n** (opcional): solo si quiere que el setter conteste en vivo a los comentarios y privados a cualquier hora.
  Si no lo tiene, el sistema funciona igual en modo «borradores para aprobar».
- **Bot de Telegram** para los avisos: se crea en el paso 6, no hace falta tenerlo ya.
- `curl` y `python3` en el ordenador (`which curl python3`).

## Paso 1. Entrevista corta
Una pregunta cada vez, en este orden. Guarda las respuestas en `~/Sistema/ops/negocio.md` a medida que contesta.
1. ¿Qué vendes, a quién y a qué precio más o menos?
2. ¿Por dónde te llegan los clientes? (reels, anuncios, recomendaciones, prospección, web…)
3. ¿Por dónde te escriben? (Instagram, WhatsApp, email, formulario…)
4. ¿Quién hay en el equipo y qué hace cada uno? ¿Cuántos closers cogen llamadas?
5. ¿Dónde tienes a tus leads y clientes? (CRM, hoja de cálculo, Notion, la cabeza…)
6. ¿Dónde están tus números? (facturas, banco, Stripe, hoja de cálculo…)
7. ¿Qué es lo que más tiempo te come ahora mismo?

Enséñale el resumen y que lo confirme.

## Paso 2. La capa de conocimiento
Crea la carpeta del sistema:
```bash
mkdir -p ~/Sistema/{prompts,marca,clientes,oferta,ops,reglas}
```
Rellena cada carpeta con lo que te haya dicho (y pregunta lo que falte, de una en una):
- `marca/voz.md`: cómo habla. Pídele 3-5 mensajes reales que haya mandado a leads o clientes y saca de ahí su tono,
  sus muletillas y lo que nunca diría. Esto es lo que hace que el setter «hable igual que él».
- `oferta/oferta.md`: qué vende, para quién, qué incluye, precio, garantía, objeciones típicas y cómo las responde.
- `clientes/`: un archivo por cliente o una exportación de su CRM. Solo en local.
- `ops/negocio.md`: lo del paso 1, el equipo y quién hace qué. `ops/closers.md`: nombre, enlace de agenda y horario
  de cada closer.
- `prompts/`: aquí irán los prompts que funcionen (empieza vacía).
- `reglas/`: en el paso 3.

Añade `~/Sistema/CLAUDE.md` con una línea por carpeta explicando qué hay, para que cualquier sesión sepa dónde mirar.

## Paso 3. Las reglas de la IA
Crea `~/Sistema/reglas/reglas.md` con estas cinco y luego pregúntale cuáles añade él:
1. **Nada sale sin tu aprobación.** Mensajes, publicaciones, pagos y borrados: siempre borrador primero.
2. **Tope de gasto por agente.** Pregúntale cuánto puede gastar como máximo cada agente (en anuncios, herramientas o
   llamadas a servicios) y apúntalo. Si un agente va a pasarse, para y pregunta.
3. **Los datos de clientes son privados.** Se quedan en local y no se comparten.
4. **Todo queda registrado.** Cada agente apunta lo que ha hecho en `~/Sistema/ops/registro.md` (fecha, agente, qué).
5. **Si duda, pregunta.**

Ejemplos de reglas suyas que puedes proponerle: «nunca prometas plazos», «no hables de precios por privado», «a los
clientes actuales no les vendas nada sin preguntarme».

## Paso 4. Los 3 pilares: marketing, ventas y finanzas
Instala los tres subagentes (si no los copió ya al instalar la skill):
```bash
mkdir -p ~/.claude/agents && cp ~/.claude/skills/sistema/agents/*.md ~/.claude/agents/
```
Luego, uno por uno, explícale qué hace, qué datos lee y pregúntale de dónde los saca él. Apunta las fuentes en el propio
archivo del agente (sección «Fuentes de este negocio»).

| Agente | Qué hace | Qué datos lee |
|---|---|---|
| `sistema-marketing` (el analista) | Cruza cada reel y cada anuncio con los leads y las ventas que trajo. Te dice qué trae clientes de verdad y no solo likes, y propone a qué mover el dinero. | Estadísticas de reels y anuncios (exportación o conector), lista de leads con su origen, ventas cerradas. |
| `sistema-ventas` (el setter) | Prepara la respuesta a cada lead con tu voz, cualifica con una pregunta por mensaje y, cuando encaja, propone la llamada con uno de tus closers por turnos. | `marca/voz.md`, `oferta/oferta.md`, `ops/closers.md`, conversaciones (pegadas, Gmail o n8n). |
| `sistema-finanzas` (el informe) | Te deja un informe de una página: cuánto facturas, quién te debe y dónde pierdes dinero. | Facturas, cobros, extracto del banco o Stripe, gastos fijos y herramientas. |

Prueba cada agente con un dato real suyo (un reel, un lead, un mes de facturas) y enséñale el resultado.

**Si quiere que el setter conteste en vivo** (alguien comenta a las 11 de la noche y le llega el privado al momento):
eso necesita n8n o la herramienta que ya use para los privados (ManyChat o similar) conectada a un modelo con el
prompt de `sistema-ventas`. Móntalo solo si lo pide, explícale que entonces los mensajes salen sin aprobación uno a uno
y acordad antes qué puede decir solo (saludo, preguntas de cualificación, enlace de agenda) y qué no (precios,
descuentos, promesas). Para el reparto de llamadas entre closers: turnos rotatorios guardados en
`ops/closers.md` (o la función de reparto de su herramienta de agenda si la tiene).

## Paso 5. El centro de mando: /parte
Crea el comando `~/.claude/commands/parte.md`:
```markdown
---
description: Parte de la mañana del sistema - dinero, leads y 3 prioridades en una página
---
Lee ~/Sistema/CLAUDE.md y ~/Sistema/reglas/reglas.md. Lanza a sistema-finanzas, sistema-ventas y sistema-marketing
para que cada uno te devuelva su resumen de ayer en 5 líneas. Con eso escribe ~/Sistema/partes/AAAA-MM-DD.md con:
1. Dinero: facturado este mes, cobros pendientes y quién, gastos raros.
2. Leads: nuevos de ayer, sin contestar, llamadas agendadas y con qué closer.
3. Marketing: qué pieza trajo leads ayer y cuál solo likes.
4. Pendiente de tu aprobación: borradores esperando tu OK.
5. Las 3 prioridades de hoy, en orden, con por qué.
Solo datos reales; si falta uno, escribe «sin dato». No envíes ni publiques nada. Al final, apunta en
~/Sistema/ops/registro.md que se ha hecho el parte.
```
Crea `~/Sistema/partes/`. Ejecútalo una vez con él (`/parte`) y ajusta lo que quiera.

Si quiere que salga solo cada mañana, ofrécele programarlo (cron, una tarea programada de Claude Code o n8n) y que
el parte le llegue por Telegram (paso 6). Solo si lo pide.

## Paso 6. Avisos a Telegram si algo falla
1. En Telegram, abre **@BotFather**, escribe `/newbot`, ponle nombre y copia el token que te da.
2. Escribe cualquier cosa a tu bot nuevo. Luego abre
   `https://api.telegram.org/bot<TOKEN>/getUpdates` y copia el número de `chat` → `id`.
3. Guarda los dos en `~/Sistema/.env` (el usuario los pega él; tú no los repites en el chat):
   ```
   TELEGRAM_TOKEN=...
   TELEGRAM_CHAT_ID=...
   ```
4. Crea `~/Sistema/ops/avisar.sh`:
   ```bash
   #!/bin/bash
   # Uso: ~/Sistema/ops/avisar.sh "Texto del aviso"
   source ~/Sistema/.env
   curl -s -X POST "https://api.telegram.org/bot${TELEGRAM_TOKEN}/sendMessage" \
     -d chat_id="${TELEGRAM_CHAT_ID}" \
     --data-urlencode text="$1" > /dev/null
   ```
   `chmod +x ~/Sistema/ops/avisar.sh` y `chmod 600 ~/Sistema/.env`. Pídele permiso y manda una prueba.
5. Añade a `reglas.md`: «Si un agente falla, le falta un dato importante o algo necesita una decisión urgente, avisa con
   `~/Sistema/ops/avisar.sh`». Ejemplos de cosas que interrumpen: una llamada perdida, un lead caliente a las 23 h, un
   cobro que falla.

## Paso 7. Traspaso humano
Escribe con él `~/Sistema/reglas/traspaso.md`: lo que **siempre decide una persona**. Propuesta para empezar:
- Cerrar una venta, dar un precio especial o un descuento.
- Cualquier pago, cambio de presupuesto en anuncios o contratación de herramientas.
- Publicar contenido.
- Contestar a un cliente enfadado, una queja o algo legal.
- Despedir a un cliente o cambiar condiciones.
- Cualquier cosa que no esté en las reglas.

Para cada caso, quién de su equipo se encarga y cómo le llega (Telegram, email, el parte).

## Al terminar
Enséñale el mapa de su sistema (carpetas, agentes, comando, avisos) en una lista corta, recuérdale que `/parte` es lo
primero de cada mañana y pregúntale qué quiere automatizar después. Apunta en `~/Sistema/ops/registro.md` que el
sistema está montado y qué ha quedado como `[[pendiente]]`.
