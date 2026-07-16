namespace CubeGame.Core.Rooms;

public class Cube
{
    private Room[,,] _rooms;
    public int _size;

    public int Size { get { return _size; } }

    public Cube(int size)
    {
        _size = size;
        _rooms = new Room[size, size, size];
    }

    public void SetRoom(Room room)
    {
        _rooms[room.X, room.Y, room.Z] = room;
    }

    public Room GetRoom(int x, int y, int z)
    {
        return _rooms[x, y, z];
    }

    public bool IsRoomSafe(int x, int y, int z)
    {
        Room r = GetRoom(x, y, z);
        if (r == null) return true;
        return r.IsSafe;
    }

    public override string ToString()
    {
        string result = "";
        for (int z = 0; z < _size; z++)
            for (int y = 0; y < _size; y++)
                for (int x = 0; x < _size; x++)
                {
                    Room r = _rooms[x, y, z];
                    if (r != null)
                        result += r.ToString() + "\n";
                }
        return result;
    }
}
