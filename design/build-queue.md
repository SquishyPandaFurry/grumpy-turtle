# Build queue

One line per item: item — section doc — S/M/L

## v01 — one animal talking (Tue–Wed) — BUILT 2026-11-24 (PR #1)
- Fly account, Sprite, OpenRouter connector + credit limit — infra-connectors.md — S
- Repo skeleton, pond server as a self-starting service — infra-connectors.md — S
- Turtle persona + memory file, `ask()` with memory append — pond-script.md / personas.md — M
- Basic page: one animal, chat box, private link — web-page.md — S
- Sleep/wake test — infra-connectors.md — S

## v02 — the full pond (Wed) — BUILT 2026-11-25 (PR #3)
- Capybara and hedgehog personas (from session with my son) — personas.md — S
- Three animal cards, pick-an-animal, auto-choose who answers — web-page.md / pond-script.md — M
- Shared pond log + pond news panel — pond-script.md / web-page.md — S
- "Pond" group chat + private chat per animal (v01 feedback) — pond-script.md / web-page.md — M
- Chat history: last 10 messages + running summary of older ones (v01 feedback) — pond-script.md / web-page.md — M
- Friendly greeting on page open, using the animal's memory (v01 feedback) — pond-script.md / web-page.md — S
- Time of day / day / season in every prompt (v01 feedback) — personas.md / pond-script.md — S
- Smaller text on phone screens, tablet stays big (v01 feedback) — web-page.md — S
- Persona variety: wider pond life, don't repeat recent topics, answer the child first (v01 feedback) — personas.md — S

## v03 — the pond lives (Thu) — BUILT 2026-11-26 (PR #5), except Pushover
- Pushover pings — infra-connectors.md — S (still open: needs a Pushover connector on the Sprite)
- Wake-up detection + gossip — pond-script.md — M
- Memory summarising past ~50 lines — personas.md — S
- Character knowledge: each animal remembers what happens between the animals, separate from the child's facts — personas.md / pond-script.md — S
- Final names: Rocky the turtle, Ferdinand the capybara, Colin the hedgehog (v02 feedback) — personas.md — S
- Private chats know the other animals and the Pond chat, never other private chats (v02 feedback) — pond-script.md — S
- Bug: Pond chat sounds like one voice; give each animal its own opinions and reactions (v02 feedback) — bugs.md / personas.md — S
- Bug: bedtime takes over every chat (v02 feedback) — bugs.md / personas.md — S
- Bug: tablet keyboard leaves half a screen; fold header and cards while typing (v02 feedback) — bugs.md / web-page.md — S

## v04 — Rocky draws (Thu–Fri) — BUILT 2026-11-27 (PR #7); drawing speed fix 2026-11-29 (PR #8); feedback done 2026-11-29
- "Everyone" in the Pond chat: the chooser can pick all, so 2-3 animals reply in turn, each seeing the earlier replies; "Everyone" chip next to "Who answers?" (v03 feedback) — pond-script.md / web-page.md — M
- Bug: animals keep reassuring and checking on him; make it a friendly chat among the animals (v03 feedback) — bugs.md / personas.md — S
- Bug: every greeting latches onto the same fact (kickboxing, school) (v03 feedback) — bugs.md / pond-script.md — S
- Bug: failed wake-up gossip is lost (v03 feedback) — bugs.md / pond-script.md — S
- Bug: out of credit looks like a hiccup; log it, ping once Pushover exists (v03 feedback) — bugs.md / infra-connectors.md — S
- Turtle command interpreter → SVG — turtle-drawing.md — M
- Slow animated drawing on the page — turtle-drawing.md — M
- Morning picture + reactions — turtle-drawing.md — S
- Type-your-own-commands box — turtle-drawing.md — S

## Polish (Fri–Sat)
- My son's drawings on the page; persona tweaks after he tests — web-page.md / personas.md — S

## Demo (Sat–Sun)
- Record video, post, submit — demo-submission.md — M
