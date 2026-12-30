# Implicit Deny

A small, silly JRPG about network engineering, written in [Blood](https://github.com/anomalyco/blood). Somebody added a `PERMIT ANY ANY` rule. It learned to walk. It is called a Jallen, there are six of them, and Jesse has had enough.

![The title screen, the opening story, the Criteria badge screen, the Server Room, and two battles](docs/screenshots.png)

This is a parody made for fun. The story, events and networks are fiction. It is not affiliated with or endorsed by any real agency or anyone else.

## Play

**In a browser, on a computer or phone:** [implicitdeny.felicitytries.com](https://implicitdeny.felicitytries.com). No saves, one sitting.

**As a Mac app, with saves:** you need a Mac with Apple silicon, macOS 15 or later, the Xcode Command Line Tools, and Blood 0.0.26.

```sh
./make-app.sh
open "Implicit Deny.app"
```

| Key | Does |
|---|---|
| Arrows or WASD | Move, and pick in menus |
| Enter, Space or Z | Talk, open, choose |
| Esc or X | Open the menu, go back |
| M | Toggle music and effects |

A short story opens the game. Press Esc, X or Back to skip it. Then start by finding Eddy Chapstick, up the path on the right. The floppy disks heal the team and save the game. Saves are kept in `~/Library/Application Support/Implicit Deny`.

## Roles

| Role | Plays like | Good at |
|---|---|---|
| Firewall Admin | Rogue | Critical hits and running away. The easiest start. |
| WAN | Warrior | Health and heavy hits |
| Automation | Wizard | Big spells, with bandwidth that refills each round |
| iSupport | Monk | Hitting twice, healing, fixing everyone's stuff |

Losing a fight gets the whole team promoted, so nobody stays stuck.

## Criteria

Criteria are time cards you wear on your badge: Morning Meeting, Lunch Time, Reply All, Fire Drill, Per My Last Email and twelve more. They heal, attack, protect, or quietly pay you.

- Every round of a battle is one hour of the working day, 9 AM to 5 PM. Play a card in its own hour and it is **on time**, for double the effect.
- Cards level up as you fight with them on.
- Everyone wears two at first, and three later. Swap them under Criteria in the menu.

## How long is it?

Three and a half hours or more. Eight work sites, from a flooded basement to a server room, and the climb up Headquarters have three floors each, with trouble tickets to answer, supervisors to get past and lost things to return. The bots in `balance.blood`, slowed to human reading speed, finish in 208 to 310 minutes.

Two very helpful people are hidden in the world. Find them and you can summon them, once in each battle. If a wall looks odd, walk into it.

## In a browser

`./make-web.sh` builds `site/game.wasm`. Serve the `site` folder with any web server. It works with a keyboard or on a phone.

The browser version is hardcore: no saves, one sitting. There is a Save button. Engineering says it is on the roadmap.

## Test

```sh
blood test --engine native jrpg_tests.blood sound_tests.blood
blood run --release jrpg.balance.main   # bots play whole games as every role
```

## Files

| File | Holds |
|---|---|
| `data.blood` | Roles, monsters, skills, items, quiz questions, maps |
| `game.blood` | Walking, talking, menus, character creation, the quiz, the shop |
| `battle.blood` | Battles |
| `story.blood` | The opening story and its pictures |
| `criteria.blood` | The time cards |
| `sites.blood` | The work sites: tickets, people, supervisors and bosses |
| `plans.blood` | Floor plans for the sites |
| `save.blood` | Reading and writing saves |
| `art.blood`, `scenery.blood`, `render.blood` | Sprites typed in as text, scenery, and every screen |
| `music.blood`, `sound.blood` | The score, made in code, and Mac playback |
| `main.blood` | The window, keys and timing |
| `web.blood`, `site/` | The browser version |
| `bot.blood`, `balance.blood`, `shots.blood` | The bot, the difficulty check and the picture tool |

Blood is early pre-alpha and changes often, so newer versions may need code changes.
