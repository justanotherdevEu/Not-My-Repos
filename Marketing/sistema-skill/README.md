# El sistema operativo de IA para tu agencia

La skill de Claude Code que monta contigo el sistema para llevar marketing, ventas y finanzas con IA, sin que nada se
mueva sin tu aprobación. La IA hace el trabajo y tú decides.

| Pieza | Qué hace |
|---|---|
| Capa de conocimiento | `~/Sistema/` con tu marca, tu oferta, tus clientes (en local), tu equipo y tus reglas |
| Reglas de la IA | nada sale sin tu aprobación, tope de gasto por agente, datos privados, todo registrado, si duda pregunta |
| Marketing | qué reels y qué anuncios traen clientes de verdad y no solo likes |
| Ventas | el setter contesta con tu forma de hablar y reparte la llamada entre tus closers |
| Finanzas | informe de una página: cuánto facturas, quién te debe y dónde pierdes dinero |
| `/parte` | cada mañana, una página con dinero, leads y 3 prioridades |
| Avisos a Telegram | si algo falla o no puede esperar, te llega un mensaje |
| Traspaso humano | la lista de lo que siempre decide una persona |

Claude Code coordina a los tres subagentes desde el centro. En `DOCUMENTO.md` tienes el mapa completo y el prompt para
pegarlo si no quieres instalar nada.

Hecho por Denís Corral · [@deniscorralvillarraso](https://instagram.com/deniscorralvillarraso) · [Sell Your AI](https://sellyourai.io)

## Cómo usarlo

```bash
git clone https://github.com/deniscorral3am/sistema-skill ~/.claude/skills/sistema
mkdir -p ~/.claude/agents && cp ~/.claude/skills/sistema/agents/*.md ~/.claude/agents/
```

Abre Claude Code y escribe `/sistema`. Te hará unas preguntas, una cada vez, y lo monta contigo.

## Licencia

MIT
