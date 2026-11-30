# 🌿 The Pond

**Three animal friends my son made up, living in a pond on a [Fly.io Sprite](https://sprites.dev).**
He chats with them on his tablet. They remember what he tells them, gossip about each other while he's away,
and the old turtle draws him wobbly pictures, one line at a time.

Built for Fly.io's **#Hacksgiving** 2026.

| 🐢 Rocky | 🦫 Ferdinand | 🦔 Colin |
| --- | --- | --- |
| A very old turtle (147, or maybe 150). Slow, remembers everything, loves strawberries, draws pictures in the mud. | A chilled capybara who's friends with everyone, far too fond of oranges and baths. | A prickly, dramatic hedgehog. Curls up when worried, complains about Rocky's drawings, secretly kind. |

## See it

| | |
| --- | --- |
| ![Rocky says hello in the Pond chat](docs/screenshots/pond.png) | ![Rocky remembers the dog's name](docs/screenshots/rocky-remembers.png) |
| **They say hello** when he comes back, each in their own voice. | **They remember.** Each animal has its own memory file. |
| ![Rocky draws a rocket, slowly](docs/screenshots/rocky-draws.png) | ![Colin moans about the crooked flames](docs/screenshots/colin-moans.png) |
| **Rocky draws** LOGO-style turtle graphics at turtle speed. | **Colin has opinions.** Pick 👋 Everyone and they all answer. |
| ![Colin catches up on the gossip](docs/screenshots/colin.png) | ![Ferdinand joins in](docs/screenshots/ferdinand-joins-in.png) |
| **Pond news.** When the Sprite wakes up they gossip about what happened. | **Ferdinand joins in**, and they talk to each other, not just to him. |

_The screenshots use made-up demo memories._

## What it does

- **Group chat and private chats.** A 🌿 Pond chat where one, some or all of the animals answer, plus a private chat with each.
- **Memory.** After each message a cheap model call asks "anything worth remembering?" and appends a line to that
  animal's memory file. Each animal also remembers pond happenings. Long memory files get summarised.
- **Wake-up gossip.** Sprites sleep when no one is using them. When he comes back after 6+ hours, the first greeting
  triggers a round of gossip between the animals and a morning picture from Rocky, shown in 📰 Pond news.
- **Rocky draws.** The model writes turtle commands (`FORWARD 50`, `RIGHT 90`, `REPEAT 4 [ … ]`). A small
  interpreter in Python turns them into line segments, and the page animates them slowly with a little turtle
  following the pen. Kids can type their own commands in the 🖍️ box too.
- **Grown-up friendly.** A private link with a secret key, UK time of day so bedtime makes sense, and a clear
  "the animals are fast asleep" message when the model credit runs out.

## How it works

```mermaid
flowchart LR
    tablet["📱 Tablet<br/>private link with key"]

    subgraph sprite["Fly.io Sprite (sleeps when idle, wakes on request)"]
        server["server.py<br/>plain Python http.server"]
        pond["pond.py<br/>prompts, chat summary,<br/>memory, gossip"]
        draw["turtle_draw.py<br/>turtle command interpreter"]
        files[("Plain files<br/>animals/*.md personas<br/>memory/*.md<br/>pond_log.md, picture.json")]
    end

    gateway["Sprites connector gateway<br/>(holds the API key)"]
    openrouter["OpenRouter<br/>Claude Haiku 4.5"]

    tablet -- "talk, greet, draw" --> server
    server --> pond
    pond --> draw
    pond <--> files
    pond -- "model calls,<br/>no API key" --> gateway
    gateway --> openrouter
```

**No API keys on the Sprite.** Every model call goes to the Sprites connector gateway, which adds the OpenRouter
credentials on the way out. The code only knows a connection ID, which only answers this Sprite.

**What happens when he sends a message:**

1. The page posts the message and the chosen animal (or 👋 Everyone) to `server.py`.
2. `pond.py` builds the prompt: the animal's persona, its memory, the latest pond news, the UK time of day,
   and the chat so far (last 10 messages plus a running summary of older ones).
3. The model replies in character. If Rocky decides to draw, his reply includes turtle commands, which
   `turtle_draw.py` runs (it never runs anything else the model writes).
4. A second, cheap call picks out anything worth remembering and appends it to the animal's memory file.
5. With 👋 Everyone, the next animal sees the previous replies, so they react to each other.

No database, no framework, no build step: Python standard library and one HTML page.

## Layout

```
pond/server.py        web server (GET /?key=…, POST /talk, /greet, /draw, GET /health)
pond/pond.py          prompts, chat history + summary, memory, wake-up gossip, model calls
pond/turtle_draw.py   LOGO-style turtle interpreter (FORWARD, RIGHT, REPEAT, COLOUR…)
pond/animals/*.md     personas (rules.md is the shared rules block)
pond/static/          the page
pond/memory/          per-animal memory (runtime data, not in git)
pond/pond_log.md      pond news (runtime data, not in git)
pond/secret_key.txt   the key in the private link (created on first start, not in git)
scripts/              test-gateway.sh, setup-service.sh, live_test.py
tests/smoke_test.py   local test with a fake gateway
design/               design docs (start with design/00-project-summary.md)
```

## Run it on a Sprite

```bash
git clone https://github.com/SquishyPandaFurry/grumpy-turtle the-pond && cd the-pond
scripts/test-gateway.sh <openrouter_connection_id>     # one test call
scripts/setup-service.sh <openrouter_connection_id>    # self-starting service on port 8080
sprite url update --auth public   # (from your laptop; check `--help`) so the tablet can reach it; the key still guards it
```

Open `https://<your-sprite-url>/?key=<key printed by setup-service.sh>` and bookmark it.

Service commands: `sprite-env services list | get pond | restart pond`, logs in `/.sprite/logs/services/pond.log`.

## Test locally

`python3 tests/smoke_test.py`
