using System;
using System.Linq;
class Program
{
    static void Main(string[] args)
    {
        double calculateSumByType<T>(T[] values)
        {
            return values[0] switch
            {
                double first => values.Aggregate(0.0, (a, b) => a + Math.Cos(Convert.ToDouble(b))),
                _ => values.Aggregate(0.0, (a, b) => a + Math.Cos(Convert.ToDouble(b)))
            };
        }

        double z;

        z = calculateSumByType(new double[] { 1, 2, 3, 4, 5, 6 });

        Console.WriteLine(z);
    }
}