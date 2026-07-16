bool isPrime(int n) {
  if (n < 2) return false;
  if (n == 2) return true;
  if (n % 2 == 0) return false;

  for (int i = 3; i * i <= n; i += 2) {
    if (n % i == 0) return false;
  }

  return true;
}

bool isPrimePower(int n) {
  if (n < 2) return false;
  if (isPrime(n)) return true;

  for (int p = 2; p <= n; p++) {
    if (!isPrime(p)) continue;

    int power = p * p;
    while (power <= n) {
      if (power == n) return true;
      power *= p;
    }
  }
  return false;
}

bool isRoomSafe(List<int> plateNumbers) {
  for (final n in plateNumbers) {
    if (isPrimePower(n)) return false;
  }

  return true;
}