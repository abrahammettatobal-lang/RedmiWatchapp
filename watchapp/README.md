# Zinarix Watch en el reloj

App rápida (Xiaomi Vela) para el Redmi Watch 6: un buzón con los avisos que te
manda Zinarix Watch desde el teléfono, y respuestas con frases rápidas o con
teclado. También tiene la pantalla **Claude**: la pregunta va al teléfono y de
ahí a tu PC, que la contesta con Claude Code (`claude -p`).

Para usarla: instala Claude Code en la PC y entra con `/login`; en Zinarix Watch
de la PC enciende *Funciones de PC → Claude en el reloj* y toca *Probar*. La PC
debe estar encendida, con la app abierta y en la misma red que el teléfono.

- `src/common/store.js`: habla con el teléfono por `@system.interconnect`.
- `src/pages/index`: el buzón. `detail`: un aviso y sus respuestas.
  `keyboard`: el teclado.

GitHub la compila en cada push (`npx aiot build`) y la sube a la versión como
`zinarix-watch.rpk`. Se instala desde la app del teléfono: Apps y carátulas →
Buzón en el reloj → Instalar en el reloj.

Mensajes (JSON):

| De → a | `t` | Campos |
|---|---|---|
| reloj → teléfono | `sync` | |
| reloj → teléfono | `reply` | `id`, `x` (texto) |
| reloj → teléfono | `del` | `id` |
| reloj → teléfono | `ask` | `id`, `x` (pregunta), `new` (1 si empieza otra plática) |
| teléfono → reloj | `ans` | `id`, `p`, `n`, `x` (parte de la respuesta), `ok` |
| teléfono → reloj | `box` | `p`, `n` (parte y total), `m` (avisos), `q` (frases) |
| teléfono → reloj | `open` | `m` (un aviso), `q` |
| teléfono → reloj | `sent` | `id`, `ok` |

Un aviso: `id`, `a` (app), `t` (quién), `b` (texto), `h` (hora), `r` (1 si se
puede contestar), `d` (1 si ya se contestó).
