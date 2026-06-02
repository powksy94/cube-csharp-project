namespace CubeGame.Core

{
    public static class MathEngine
    {

        // ----------------------
        // 1. Check if a number is prime 
        // ----------------------
        public static bool IsPrime(int n)
        {
            if (n < 2) return false;
            if (n == 2) return true;
            if (n % 2 == 0) return false;

            for (int i = 3; i * i <= n; i += 2)
                if (n % i == 0) return false;

            return true;
        }

        // ---------------------------------
        // 2. Check if a number is a prime power
        // ex: 4=2² 8=2³ 9=3² 25=5²
        // ----------------------------------
        public static bool IsPrimePower(int n)
        {
            if (n < 2) return false;
            if (IsPrime(n)) return true; // p^1

            for (int p = 2; p <= n; p++)
            {
                if (!IsPrime(p)) continue;

                int power = p * p;
                while (power <= n)
                {
                    if (power == n) return true;
                    power *= p;
                }
            }
            return false;
        }

        // ----------------------------------
        // 3.   Check if a room is safe
        //      A room is safe if none of its
        //      plate numbers is a prime power
        // -----------------------------------
        public static bool IsRoomSafe(int[] plateNumbers)
        {
            foreach(int n in plateNumbers)
                if (IsPrimePower(n)) return false;

            return true;
        }
    }
}