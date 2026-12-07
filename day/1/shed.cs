Console.WriteLine(
    File.ReadAllLines("input")
        .Select(int.Parse)
        .GroupBy(x => x)
        .OrderByDescending(g => g.Count())
        .Select(g => g.Key)
        .Take(3)
        .Aggregate(1, (acc, id) => acc * id));
