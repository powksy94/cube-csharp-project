using System;
using System.Collections.Generic;

namespace CubeGame.Core.Entities
{
    public class Player
    {
        // Current position in the grid
        public int X { get; private set; }
        public int Y { get; private set; }
        public int Z { get; private set; }

        // Staring position
        public int StartX { get; private set; }
        public int StartY { get; private set; }
        public int StartZ { get; private set; }

        // Player state
        public bool IsAlive { get; private set; }
        public int MoveCount { get; private set; }

        // History of visited rooms
        private List<(int x, int y, int z)> _visitedRooms;
        public IReadOnlyList<(int x, int y, int z)> VisitedRooms => _visitedRooms;

        public Player(int startX, int startY, int startZ)
        {
            X = startX;
            Y = startY;
            Z = startZ;

            StartX = startX;
            StartY = startY;
            StartZ = startZ;

            IsAlive = true;
            MoveCount = 0;
            _visitedRooms = new List<(int, int, int)>();
            _visitedRooms.Add((X, Y, Z));
        }

        // Attempts to move the player, returns true if successful
        public bool TryMove(Direction direction, int gridSize)
        {
            if (!IsAlive) return false;

            int newX = X;
            int newY = Y;
            int newZ = Z;

            switch (direction)
            {
                case Direction.North: newZ -= 1; break;
                case Direction.South: newZ += 1; break;
                case Direction.East: newX += 1; break;
                case Direction.West: newX -= 1; break;
                case Direction.Up: newY += 1; break;
                case Direction.Down: newY -= 1; break;
            }

            // Check if new position is inside the grid
            if (!IsInsideGrid(newX, newY, newZ, gridSize))
                return false;

            X = newX;
            Y = newY;
            Z = newZ;
            MoveCount++;
            _visitedRooms.Add((X, Y, Z));

            return true;
        }

        // Check if a position is within the grid bounds
        private bool IsInsideGrid(int x, int y, int z, int gridSize)
        {
            return x >= 0 && x <= gridSize &&
                    y >= 0 && y <= gridSize &&
                    z >= 0 && z <= gridSize;
        }

        // Kills the player (called by Trapsystem)
        public void Kill()
        {
            IsAlive = false;
        }

        // Check if the player has already visited a room
        public bool HasVisited(int x, int y, int z)
        {
            return _visitedRooms.Contains((x, y, z));
        }

        // Returns current position as a tuple
        public (int x, int y, int z) GetPosition()
        {
            return (X, Y, Z);
        }

        public override string ToString()
        {
            return $"Player at ({X},{Y},{Z}) | Alive: {IsAlive} | Moves: {MoveCount}";
        }
    }

    // All possible movement directions
    public enum Direction
    {
        North,
        South,
        East,
        West,
        Up,
        Down
    }
}