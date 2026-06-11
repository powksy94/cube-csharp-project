using System;
using System.Collections.Generic;

namespace CubeGame.Core.Rooms
{
    public static class RoomGenerator
    {
        // Generates room coordinates [x, y, z] based on position in the cube
        // Faithful to the film: numbers are not random, they follow prime logic
        public static int[] GenerateCoordinates(int x, int y, int z, int cubeSize)
        {
            // Each room coordinate = position * prime factor
            int[] pool = { 
                1, 2, 3, 5, 7, 11, 13, 17, 19, 23, 25,
                27, 29, 31, 32, 37, 41, 43, 47, 49, 53, 64, 125, 128
            };

            int seed = (x * 73 + y * 37 + z * 17 + x * y * z + 1);
            int cx = (pool[seed % pool.Length] % cubeSize) + 1;

            seed = (x * 53 + y * 97 + z * 31 + (x + 1) * (z + 1));
            int cy = (pool[seed % pool.Length] % cubeSize) + 1;

            seed = (x * 19 + y * 61 + z * 89 + (y + 1) * (z + 1));
            int cz = (pool[seed % pool.Length] % cubeSize) + 1;

            return new int[] { cx, cy, cz };
        }

        // Generate all rooms int the cube grid
        public static Room[,,] GenerateCube(int size)
        {
            Room[,,] grid = new Room[size, size, size];

            for (int x = 0; x < size; x++)
                for (int y = 0; y < size; y++)
                    for (int z = 0; z < size; z++)
                    {
                        int[] coords = GenerateCoordinates(x, y, z, size);
                        grid[x, y, z] = new Room(x, y, z, coords);
                    }

            return grid;
        }

        // Finds the exit point (outside the cube, adjacent to a safe border room)
        public static (int x, int y, int z) FindExit(Room[,,] grid, int size)
        {
            for (int x= 0; x < size; x++)
                for (int y = 0; y < size; y++)
                    for (int z = 0; z < size; z++)
                    {
                        // Only check border rooms
                        bool isBorder = x == 0 || y == 0 || z == 0 ||
                                        x == size - 1 || y == size - 1 || z == size - 1;

                        // The exit is the safe border room itself
                        // but represents a door leading OUTSIDE the cube
                        if (isBorder && grid[x, y, z].IsSafe)
                            return (x, y, z); // position of the room with the exit door
                    }

            // Fallback if no safe border room found
            return (-1, -1, -1); // -1 = outside the cube bounds = true exit
        }
    }
}