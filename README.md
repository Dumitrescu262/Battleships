# Battleships

The board will be represented as a matrix, where '-' is an empty field, 'X' is the head of the ship and 'x' the body.
Hitting the head will sink the whole ship, hitting the body will not. Gettin hit is marked by a 'O' in the matrix.

Each ship can be either placed vertically or horizontally. It's not possible for two ships to share a space or for a ship to get out of the matrix. The player will also have to specify which end the ships head will be at.

There are 4 types of ships - Shinano (length 5), Yamato (length 4), Belfast (length 3).
The player can only place one of the first, two of the second and three of the last.
The grid's size is 10x10.

When placing the ship, writing anything other than a number may lead to undefined behaviour! The matrix bounds and collisions with other ships are verified by the program.

After each ship placed, the player will be able to see his grid in the terminal.
When the first player is done placing his ships, it's the second one's turn.

Each player has to only be able to see his grid. 


Main - the game - winner message when the other player doesn't have anymore ships
Shot - message, water, modified matrix
Build - building the matrix
Show - printing the matrix in the terminal

rdi - the actual grid, no matter the player
rdx - the first helper grid