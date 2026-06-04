namespace CubeGame.Core.Trap
{
	public class TrapSystem
	{
		private static readonly Dictionary<TrapType, TrapDefinition> _defaultTraps = new()
		{
			{ TrapType.Wire, new TrapDefinition(TrapType.Wire, TriggerType.OnEnter, false, 0, "A wire trap that slows you down.") },

			{ TrapType.Acid, new TrapDefinition(TrapType.Acid, TriggerType.OnStay, true, 2, "Acid that burns you slowly.") },

			{ TrapType.Fire, new TrapDefinition(TrapType.Fire, TriggerType.OnEnter, true, 1, "Fire that burns you instantly.") },

			{ TrapType.Electricity, new TrapDefinition(TrapType.Electricity, TriggerType.OnMove, true, 0, "Electricity that kills you on move.") }
		};

		public TrapDefinition GetTrap(TrapType type)
		{
			if (type == TrapType.None)
				throw new InvalidTrapException(type);

			if (!_defaultTraps.TryGetValue(type, out var trap))
				throw new InvalidTrapException(type);

			return trap;
		}

		public void TriggerTrap(TrapType type)
		{
			var trap = GetTrap(type);
			// Delay handling
			if (trap.Delay > 0)
				Thread.Sleep(trap.Delay * 1000);

			throw new TrapTriggeredException(type);
		}
	}
}