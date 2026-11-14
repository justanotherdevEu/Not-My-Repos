# Open Reply: tu ManyChat gratis

Cómo montamos Open Reply, la alternativa de código abierto a ManyChat, para que alguien comente una palabra en tu
reel y le llegue el privado con tu recurso al momento. Y cómo dejamos a Claude manejándolo.

## Qué es
[Open Reply](https://github.com/diwenne/openreply) es software libre (licencia MIT) que vigila los comentarios de tus
posts de Instagram y, si alguien escribe tu palabra, le manda un privado por la API oficial de Meta. Lo alojas tú: sin
cuotas de software ni límite de cuentas. Pagas solo el servidor y, si lo eliges, el proveedor de conexión.

| | ManyChat | Open Reply |
|---|---|---|
| Comenta PALABRA → privado | Sí | Sí |
| Botones con enlace | Sí | Sí (hasta 2, con clics medidos) |
| Solo para seguidores | Sí | Sí |
| Respuesta pública al comentario | Sí | Sí |
| Varias cuentas | Según plan | Sí, sin límite de software |
| Código abierto y en tu servidor | No | Sí |

## Lo que necesitas
- Una cuenta de Instagram profesional (empresa o creador).
- Un sitio donde alojarlo: un VPS con Docker/Easypanel, o Vercel + un worker siempre encendido.
- PostgreSQL, Redis, un dominio con HTTPS y un servicio de correo para entrar con enlace mágico.
- La conexión con Instagram: tu propia app de Meta (gratis, más pasos) o Zernio (de pago, sin app de Meta).

## Paso a paso
1. **Clona el repo:** `git clone https://github.com/diwenne/openreply`. La guía oficial está en `docs/setup.md`.
2. **Despliega** la web y el worker, con la base de datos y Redis. Comprueba que entras con el enlace del correo.
3. **Conecta Instagram** en Ajustes (app de Meta o Zernio).
4. **Si vienes de ManyChat:** desconéctalo de esa cuenta y da el control de las conversaciones a Open Reply en Meta
   Business Suite; si no, los botones fallan con «not the thread owner».
5. **Crea la campaña:** palabra, reel, mensaje con `{username}`, botón con tu enlace, respuesta pública y, si quieres,
   «solo seguidores».
6. **Prueba** comentando la palabra desde otra cuenta y revisa el registro de privados.

## Que lo haga Claude
Con Claude Code le pides en lenguaje normal «crea una campaña para el reel de mañana con la palabra GUIA y este enlace»:
la monta desde el panel con el navegador, te la enseña y la activa cuando le das el OK. Con la API y el MCP de solo
lectura de Open Reply te dice qué campañas convierten mejor.

## El prompt (si no quieres instalar la skill)
```text
Quiero montar Open Reply (github.com/diwenne/openreply), la alternativa open source a ManyChat, para que cuando alguien
comente una palabra en mi reel le llegue un privado con mi enlace. Guíame paso a paso, una pregunta cada vez:
1) dónde alojarlo ([mi VPS con Easypanel / Vercel + worker]) y cómo conectar Instagram ([mi app de Meta / Zernio]);
2) despliega la web, el worker, PostgreSQL y Redis siguiendo docs/setup.md y rellena el .env conmigo sin pedirme
   que pegue claves en el chat; 3) conecta mi cuenta; 4) crea la primera campaña con la palabra [PALABRA] y el enlace
   [ENLACE] y pruébala; 5) déjame un OPEN-REPLY.md con dónde está todo. Nunca me pidas la contraseña de Instagram y no
   actives nada sin mi OK.
```
