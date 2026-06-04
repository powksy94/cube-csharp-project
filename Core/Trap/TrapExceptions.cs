namespace CubeGame.Core.Trap
{
    public class TrapException : Exception
    {
        public TrapType TrapType { get; }

        public TrapException(TrapType trapType, string message)
            : base(message)
        {
            TrapType = trapType;
        }
    }

    public class TrapTriggeredException : TrapException
    {
        public TrapTriggeredException(TrapType trapType)
            : base(trapType, $"Trap {trapType} has been triggered.")
        {
        }
    }

    public class InvalidTrapException : TrapException
    {
        public InvalidTrapException(TrapType trapType)
            : base(trapType, $"Trap {trapType} is not valid.")
        {
        }
    }
}