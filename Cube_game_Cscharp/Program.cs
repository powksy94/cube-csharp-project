using CubeGame.Core;
using CubeGame.Core.Rooms;
using CubeGame.Core.Grid;

// === TEST MATH ENGINE ===
Console.WriteLine("=== TEST MATH ENGINE ===");
Console.WriteLine($"IsPrime(7)        → {MathEngine.IsPrime(7)}");
Console.WriteLine($"IsPrime(10)       → {MathEngine.IsPrime(10)}");
Console.WriteLine($"IsPrimePower(8)   → {MathEngine.IsPrimePower(8)}");
Console.WriteLine($"IsPrimePower(6)   → {MathEngine.IsPrimePower(6)}");

// === TEST ROOM SAFETY ===
Console.WriteLine("\n=== TEST ROOM SAFETY ===");
int[] salleD = { 1, 6, 14 };
int[] salleP = { 4, 6, 14 };
Console.WriteLine($"Salle {{1,6,14}} safe ? {MathEngine.IsRoomSafe(salleD)}");  // true
Console.WriteLine($"Salle {{4,6,14}} safe ? {MathEngine.IsRoomSafe(salleP)}");  // false

// === TEST ROOM ===
Console.WriteLine("\n=== TEST ROOM ===");
Room r1 = new Room(1, 2, 3, new int[] { 1, 6, 14 });
Room r2 = new Room(4, 5, 6, new int[] { 4, 6, 14 });
Console.WriteLine(r1); // SAFE
Console.WriteLine(r2); // DANGER

// === TEST CUBE ==
Console.WriteLine("\n=== TEST CUBE ===");
Cube cube = new Cube(3);
cube.SetRoom(new Room(0, 0, 0, new int[] { 1, 6, 14 }));
cube.SetRoom(new Room(1, 0, 0, new int[] { 4, 6, 14 }));
cube.SetRoom(new Room(2, 0, 0, new int[] { 9, 3, 7 }));
Console.WriteLine(cube);

Console.WriteLine("\n=== TEST ROOM GENERATOR ===");
int size = 3;
Room[,,] grid = RoomGenerator.GenerateCube(size);

for (int x = 0; x < size; x++)
    for (int y = 0; y < size; y++)
        for (int z = 0; z < size; z++)
        {
            Room r = grid[x, y, z];
            Console.WriteLine(r); // ToString() fait tout le travail
        }

var exit = RoomGenerator.FindExit(grid, size);
Console.WriteLine($"\nExit door at room: ({exit.x},{exit.y},{exit.z})");
