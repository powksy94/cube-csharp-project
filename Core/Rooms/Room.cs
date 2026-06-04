namespace CubeGame.Core.Rooms
{
    // Represents a single room in the cube
    public class Room
    {
        // Real coordinates (hidden from the player)
        public int X { get; }
        public int Y { get; }
        public int Z { get; }

        // Numbers displayed on the room plates (what the player sees)
        public int[] PlateNumbers { get; }

        // A room is safe if none of its plate numbers is a prime number
        public bool IsSafe => MathEngine.IsRoomSafe(PlateNumbers);

        public Room(int x, int y, int z, int[] plateNumbers)
        {
            X = x;
            Y = y;
            Z = z;
            PlateNumbers = plateNumbers;
        }

        public override string ToString()
        {
            string plates = string.Join(",", PlateNumbers);
            return $"Room ({X},{Y},{Z}) [{plates}] -> {(IsSafe ? "SAFE" : "DANGER")}";
        }
    }
}