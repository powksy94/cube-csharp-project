using System;
using System.Collections.Generic;
using CubeGame.Core.Rooms;

namespace CubeGame.Core.Grid
{
    public class CubeShifter
    {
        private Room[,,] _grid;
        private int _size;
        private Random _random;

        public CubeShifter(Room[,,] grid, int size)
        {
            _grid = grid;
            _size = size;
            _random = new Random();
        }

        public void SlideRandom(int playerX, int playerY, int playerZ)
        {
            var candidates = new System.Collections.Generic.List<(int axis, int index)>();

            for (int i = 1; i <= _size; i++)
            {
                if (Math.Abs(i - playerX) > 1) candidates.Add((0, i));
                if (Math.Abs(i - playerY) > 1) candidates.Add((1, i));
                if (Math.Abs(i - playerZ) > 1) candidates.Add((2, i));
            }

            if (candidates.Count == 0) return;

            var (axis, idx) = candidates[_random.Next(candidates.Count)];

            switch (axis)
            {
                case 0: SlideX(idx); break;
                case 1: SlideY(idx); break;
                case 2: SlideZ(idx); break;
            }
        }

        private void SlideX(int x)
        {
            for (int z = 1; z <= _size; z++)
            {
                Room temp = _grid[x - 1, _size - 1, z - 1];
                for (int y = _size; y > 1; y--)
                    _grid[x - 1, y - 1, z - 1] = _grid[x - 1, y - 2, z - 1];
                _grid[x - 1, 0, z - 1] = temp;
            }
        }

        private void SlideY(int y)
        {
            for (int z = 1; z <= _size; z++)
            {
                Room temp = _grid[_size - 1, y - 1, z - 1];
                for (int x = _size; x > 1; x--)
                    _grid[x - 1, y - 1, z - 1] = _grid[x - 2, y - 1, z - 1];
                _grid[0, y - 1, z - 1] = temp;
            }
        }
        private void SlideZ(int z)
        {
            for (int x = 1; x <= _size; x++)
            {
                Room temp = _grid[x - 1, _size - 1, z - 1];
                for (int y = _size; y > 1; y--)
                    _grid[x - 1, y - 1, z - 1] = _grid[x - 1, y - 2, z - 1];
                _grid[x - 1, 0, z - 1] = temp;
            }
        }
    }
}