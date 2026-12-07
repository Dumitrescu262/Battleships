# ⚓ Battleships — written in x86-64 Assembly

> A two-player, turn-based naval battle game for the terminal, written entirely in **NASM x86-64 assembly**.

![Language](https://img.shields.io/badge/language-x86--64%20Assembly-blue)
![Assembler](https://img.shields.io/badge/assembler-NASM-orange)
![Platform](https://img.shields.io/badge/platform-Linux-lightgrey)
![License](https://img.shields.io/badge/license-MIT-green)

Two admirals, one terminal, six ships each. Hide your fleet, take turns firing at the enemy's waters, and be the first to sink all of the opponent's ships.

---



## ✨ Features

- 🎮 **Local two-player mode** on a single terminal (hot-seat)
- 🗺️ **10×10 grid** for each player, printed with **numbered rows and columns**
- 🔭 **Shot-tracking board** — below your own fleet you see the enemy's waters, slowly revealed by your shots: misses, hits and destroyed ships
- 🌫️ **Fog of war** — you never see where the opponent has fired; the only change on your own board is when one of your ships sinks and disappears
- 🚢 **Three ship classes** with different lengths
- 🎯 **Head-shot mechanic** — hit a ship's head and the whole ship goes down
- ✅ **Input validation** — board limits, ship collisions and repeated shots are all checked
- 🕵️ **Hidden boards** — the screen is cleared between turns so nobody sees the other player's fleet

---

## 🛠 Requirements

The game runs on **Linux x86-64** (WSL works too). You will need:

| Tool   | Purpose                             |
|--------|-------------------------------------|
| `nasm` | Assembles the `.asm` sources        |
| `gcc`  | Links the objects against the C library (`printf`, `scanf`, `getchar`) |
| `make` | Runs the build                      |

On Debian / Ubuntu:

```bash
sudo apt install nasm gcc make
```

---

## 🚀 Building and Running

```bash
# Clone the repository
git clone <repository-url>
cd Battleships

# Build and run the game
make run
```

To remove the build output (object files and executable):

```bash
make clean
```

---

## 🎲 How to Play

### The Board

Each player has a **10×10** grid. Rows and columns are numbered **0 to 9**, and a position is given as **two numbers separated by a space**: first the **row**, then the **column**.

Every board is printed with the column numbers on top and the row numbers on the left:

```
  0 1 2 3 4 5 6 7 8 9
0 - - - - - - - - - -
1 - - X x x - - - - -
2 - - - - - - - - - -
3 - - - - - - - X - -
4 - - - - - - - x - -
5 - - - - - - - x - -
6 - - - - - - - - - -
...
```

The symbols mean different things on the two boards you see during the battle.

**Your board** (your own fleet):

| Symbol | Meaning                          |
|:------:|----------------------------------|
| `-`    | Empty water, or one of your ships that has been sunk |
| `X`    | Head of a ship                   |
| `x`    | Body of a ship                   |

**The opponent's board** (the shot-tracking board):

| Symbol | Meaning                          |
|:------:|----------------------------------|
| `-`    | A tile you haven't shot yet      |
| `o`    | You missed                       |
| `x`    | You hit a ship's body            |
| `X`    | You hit a ship's head and destroyed the ship |

### The Fleet

Each player has **6 ships**:

| Ship        | Length | Count |
|-------------|:------:|:-----:|
| **Shinano** | 5      | 1     |
| **Yamato**  | 4      | 2     |
| **Belfast** | 3      | 3     |

### Phase 1 — Placing Ships

Player 1 places their fleet first, then Player 2. At the start, your empty board is printed so you can see the coordinates. For each ship:

1. **Choose the head position**: type the row and the column, e.g. `3 7`.
2. **Choose the direction** in which the body extends from the head:

   | Key | Direction |
   |:---:|-----------|
   | `D` | Down      |
   | `U` | Up        |
   | `L` | Left      |
   | `R` | Right     |

   > Use **capital letters**.

Ships can only be placed **horizontally or vertically**. A ship **cannot leave the board** and **cannot overlap** another ship. If a placement is not valid, you are asked to try again.

After each ship is placed, your board is printed so you can see your fleet. When you are done, press **ENTER** to end your turn. The screen is cleared so the next player can't see your ships.

### Phase 2 — Battle

The players take turns, **one shot per turn**. On your turn:

1. Press **ENTER** to see the boards. Two boards are printed:
   - **your board** (on top): your fleet. You **don't see where the opponent has shot**. The only change is when one of your ships is destroyed: its head and its whole body turn into `-`, so the ship disappears from the board;
   - **the opponent's board** (below): the enemy's waters as you have discovered them so far: `o` where you missed, `x` where you hit a ship's body and `X` where you hit a head and destroyed the ship. Everything else stays hidden, so you find the enemy's ships little by little.

   Below them you can see how many enemy ships you have destroyed so far.
2. Type the coordinates of your target (`row column`), e.g. `4 2`.
3. The game tells you what happened:

   | Result | What it means |
   |--------|---------------|
   | 🫧 **Miss** | You hit empty water. |
   | 💥 **Hit** | You hit a ship's **body**. The ship is damaged but still afloat. |
   | ☠️ **Destroyed** | You hit a ship's **head**. **The whole ship sinks at once**, no matter how much of its body was left. |

4. Press **ENTER** to end your turn and pass the terminal to the other player.

If you shoot a tile you have already shot, or enter coordinates outside the board, the game asks you to try again.

> 💡 **Strategy tip:** Hitting the body only damages a ship, but finding the head sinks it right away. Think about where your opponent might have put their heads, and protect your own!

### Winning

The first player to **destroy all 6 enemy ships** wins the battle! 🏆

---

## 📂 Project Structure

```
Battleships/
├── main.asm    # Entry point: welcome screen, both players' placement phases, starts the game
├── build.asm   # Ship placement: input, validation, bounds and collision checks
├── game.asm    # Battle loop: turns, shooting, hit/sink logic, victory
├── show.asm    # Prints a 10×10 grid to the terminal
├── Makefile    # Build rules (nasm + gcc)
└── LICENSE     # MIT License
```

**How it works internally:** each player has three 100-byte arrays:

- a **visible grid** holding the player's own fleet (`-`, `X`, `x`). It is not changed by shots; only when a ship sinks are all of its tiles set back to `-`;
- a **helper grid** that records which ship owns every tile and which tile is its head. This lets the game sink a whole ship when its head is hit, and detect tiles that were already shot;
- a **hit board** that starts filled with `-` and gets `o` (miss), `x` (body hit) or `X` (head hit) on every tile the opponent fires at. It is printed as the opponent's shot-tracking board and only shows the tiles that were actually shot.

The game uses the C standard library (`printf`, `scanf`, `getchar`) for input and output, and ANSI escape codes to clear the screen between turns.

---

## ⚠️ Known Limitations

- When asked for coordinates, **type numbers only**. Typing letters or other characters may cause undefined behaviour.
- The game is played locally on one terminal, so players should look away while the other one is playing.

---

## 📜 License

This project is licensed under the **MIT License**. See [LICENSE](LICENSE) for details.

---

## 🎓 About This Project

This game was made as a **learning project** to get a deeper understanding of **x86-64 assembly**: registers, memory addressing, the stack, calling conventions and working with the C standard library at a low level. No AI was used for the implementation.
