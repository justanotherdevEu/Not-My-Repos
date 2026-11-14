---
name: open-reply
description: Monta contigo Open Reply, la alternativa gratis y de código abierto a ManyChat - alguien comenta una palabra en tu reel y le llega el privado con tu enlace al momento. Despliega tu propia copia (servidor o Vercel + worker), con base de datos, Redis y correo, conecta tu cuenta de Instagram (tu propia app de Meta, gratis, o Zernio, de pago) y crea tu primera campaña «comenta PALABRA → privado», y deja a Claude Code manejándolo por ti. Úsala cuando digan /open-reply, «comenta DM», «alternativa a ManyChat», «quiero dejar ManyChat», «automatizar los privados de Instagram gratis» o «Open Reply».
---

# /open-reply: tu ManyChat gratis, en tu propio servidor

Al terminar, el usuario tiene su copia de Open Reply funcionando y una campaña probada: comenta la palabra desde otra
cuenta y le llega el privado. Sigue `DOCUMENTO.md`. Español de España, cercano, una pregunta cada vez.
**Nunca pidas la contraseña de Instagram** (Open Reply usa la API oficial de Meta). Las claves van en el archivo de
entorno del servidor, nunca en el chat ni en un repo. Nada se publica ni se envía sin el OK del usuario.

## Paso 0. Elegir el camino (2 preguntas)
1. ¿Dónde lo alojamos? a) un servidor propio (VPS) con Docker o Easypanel, b) Vercel para la web + un worker siempre
   encendido (Railway, Render o un VPS). Recomienda a) si ya tiene un VPS.
2. ¿Cómo conectamos Instagram? a) su propia app de Meta (gratis, más pasos: revisión de Meta), b) Zernio (de pago,
   sin app de Meta). Explícale la diferencia sin inventar precios: que los mire en zernio.com.
La cuenta de Instagram tiene que ser profesional (empresa o creador). Si usa ManyChat en esa cuenta, avísale del paso
de migración (desconectar ManyChat y dar el control de las conversaciones a Open Reply en Meta Business Suite).

## Paso 1. Tu copia
`git clone https://github.com/diwenne/openreply` (o un fork suyo). Lee con él `docs/setup.md` del repo y síguelo.
Necesita: PostgreSQL, Redis, una URL pública con HTTPS, correo para el inicio de sesión por enlace (Resend, Brevo…)
y el worker siempre encendido. Rellena `.env` con él, variable a variable, sin pegar claves en el chat.

## Paso 2. Desplegar
- **VPS / Easypanel:** servicios web, worker, postgres y redis; dominio con HTTPS.
- **Vercel:** botón «Deploy with Vercel» del repo + el worker en otro sitio, apuntando a la misma base de datos y Redis.
Comprueba que la web abre, que puede entrar con el enlace del correo y que el worker está vivo en los logs.

## Paso 3. Conectar Instagram
Según el paso 0: app de Meta (permisos de mensajes y comentarios, webhook `comments` y `messages`) o Zernio
(`docs/zernio.md`). Conecta la cuenta en Ajustes.

## Paso 4. La primera campaña
Con él: palabra (p. ej. GUIA), el reel, el mensaje (usa `{username}`), el botón con su enlace, la respuesta pública y,
si quiere, «solo para seguidores». Prueba comentando desde otra cuenta y mira el registro de privados.

## Paso 5. Que lo maneje Claude
- Estadísticas y enlaces: la API y el MCP de solo lectura de Open Reply (claves por espacio de trabajo) → Claude le dice
  qué campaña funciona mejor.
- Crear y cambiar campañas: Claude Code las crea por él desde el panel con el navegador (Playwright) o, si tiene su
  servidor, directamente con él revisando cada paso. Siempre le enseña la campaña antes de activarla.
- Deja apuntado en un `OPEN-REPLY.md` dónde está todo (URL, servicios, cómo reiniciar el worker), sin claves.
