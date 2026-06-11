using CubeGame.Core.Entities;
using CubeGame.Core.Rooms;
using CubeGame.Core.Grid;

namespace CubeGame.Core
{
    public class GameManager
    {
        // --- Fields ---
        private Room[,,] _grid;
        private Player _player;
        private (int x, int y, int z) _exit;
        private int _size;

        // --- State ---
        public bool IsGameOver { get; private set; }
        public bool IsVictory { get; private set; }
        public string StatusMessage { get; private set; }

        // ------------
        // Constructor
        // ------------
        public GameManager(int size = 3)
        {
            _size = size;
        }

        // -----------------
        // Start a new game
        // -----------------
        public void StartGame()
        {
            // Generate the grid
            _grid = RoomGenerator.GenerateCube(_size);

            // Find the exit
            _exit = RoomGenerator.FindExit(_grid, _size);

            // Spawn player at (0,0,0)
            _player = new Player(0, 0, 0);

            // Reset state
            IsGameOver = false;
            IsVictory = false;
            StatusMessage = "Game started. Find exit!";
        }

        // ------------------------------
        // Process a player move
        // ------------------------------
        public void ProcessMove(Direction direction)
        {
            if (IsGameOver) return;

            // Try to move
            bool moved = _player.TryMove(direction, _size);

            if (!moved)
            {
                StatusMessage = "Can't move in that direction.";
                return;
            }

            // Get current room
            var (x, y, z) = _player.GetPosition();
            Room currentRoom = _grid[x, y, z];

            // Check trap
            if (!currentRoom.IsSafe)
            {
                _player.Kill();
                IsGameOver = true;
                StatusMessage = $"💀 Trap triggered at ({x},{y},{z})! Game over.";
                return;
            }

            // Check exit
            if (x == _exit.x && y == _exit.y && z == _exit.z)
            {
                IsVictory = true;
                IsGameOver = true;
                StatusMessage = $"🎉 You found the exit at ({x},{y},{z})! You win!";
                return;
            }

            StatusMessage = $"Moved to ({x},{y},{z}). Room is safe. Moves:" +
                $"{_player.MoveCount}";
        }

        // -----------------------
        // Get current room info
        // -----------------------
        public Room GetCurrentRoom()
        {
            var (x, y, z) = _player.GetPosition();
            return _grid[x, y, z];
        }

        public override string ToString()
        {
            return $"GameManager | Size: {_size} | Exit {_exit} | {_player}";
        }
    }
}