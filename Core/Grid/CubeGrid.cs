using System;
using System.Collections.Generic;
using CubeGame.Core.Rooms;

namespace CubeGame.Core.Grid
{
    public class CubeGrid
    {
        private Room[,,] _grid;
        private Random _random;
        public int GridSize { get; private set; }

        public CubeGrid(int gridSize)
        {
            GridSize = gridSize;
            _random = new Random();
            _grid = new Room[gridSize, gridSize, gridSize];
            GenerateRoom();
        }

        private void GenerateRoom()
        {
            for (int x = 1; x <= GridSize; x++)
                for (int y = 1; y <= GridSize; y++)
                    for (int z = 1; z <= GridSize; z++)
                    {
                        int[] numbers = RoomGenerator.GenerateCoordinates(x, y, z, GridSize);
                        _grid[x - 1, y - 1, z - 1] = new Room(x, y, z, numbers);
                    }
        }

        public Room GetRoom(int x, int y, int z)
        {
            if (!IsInsideGrid(x, y, z))
                throw new ArgumentOutOfRangeException("Position outside the grid");

            return _grid[x - 1, y - 1, z - 1];
        }

        public bool IsInsideGrid(int x, int y, int z)
        {
            return x >= 1 && x <= GridSize &&
                    y >= 1 && y <= GridSize &&
                    z >= 1 && z <= GridSize;
        }

        public bool IsBorderRoom(int x, int y, int z)
        {
            return  x == 1 || x == GridSize ||
                    y == 1 || y == GridSize ||
                    z == 1 || z == GridSize;
        }

        // Return a random safe starting position away from borders
        public (int x, int y, int z) GetStartPosition()
        {
            var candidates = new System.Collections.Generic.List<(int, int, int)>();

            for (int x = 2; x <= GridSize - 1; x++)
                for (int y = 2; y <= GridSize - 1; y++)
                    for (int z = 2; z <= GridSize - 1; z++)
                    {
                        if (GetRoom(x, y, z).IsSafe)
                            candidates.Add((x, y, z));
                    }
            if (candidates.Count == 0)
                throw new Exception("No safe starting room found");

            return candidates[_random.Next(candidates.Count)];
        }

        // Exit is outside the cube - a border safe room
        public (int x, int y, int z) GetExitPosition()
        {
            for (int x = 1; x <= GridSize; x++)
                for (int y = 1; y <= GridSize; y++)
                    for (int z = 1; z <= GridSize; z++)
                    {
                        if (IsBorderRoom(x, y, z) && GetRoom(x, y, z).IsSafe)
                            return (x, y, z);
                    }
            throw new Exception("No safe exit room found");
        }

        public override string ToString()
        {
            return $"CubeGrid [{GridSize}*{GridSize}*{GridSize}]";
        }
    }
}