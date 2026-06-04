namespace CubeGame.Core.Trap
{
    public enum TrapType
    {
        None,
        Wire,
        Acid,
        Fire,
        Electricity
    }

    public enum TriggerType
    {
        OnEnter,
        OnMove,
        OnStay,
    }

    public class TrapDefinition
    {
        public TrapType Type { get; set; }
        public TriggerType Trigger { get; set; }
        public bool IsLethal { get; set; }
        public int Delay { get; set; } // in seconds
        public string Description { get; set; }

        public TrapDefinition(TrapType type, TriggerType trigger, bool isLethal, int delay, string description)
        {
            Type = type;
            Trigger = trigger;
            IsLethal = isLethal;
            Delay = delay;
            Description = description;
        }
    }
}