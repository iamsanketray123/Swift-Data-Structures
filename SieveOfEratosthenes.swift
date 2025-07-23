    func sieve(_ num: Int) -> [Int] {
        guard num >= 2 else { return Set<Int>() }
        
        var primes = Array(repeating: true, count: num + 1)
        var ans = [Int]()
        
        for i in 2...Int(sqrt(Double(num))) where primes[i] {
            for j in stride(from: i*i, to: num + 1, by: i) {
                primes[j] = false
            }
        }
        
        for i in 2...num where primes[i] {
            ans.append(i)
        }
        
        return ans
    }
