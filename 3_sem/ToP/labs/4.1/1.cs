using System;
class Program
{
    static void Main()
    {
        var func = new []
        {
            (double x0, double x1, double x2, double x3, double x4, double x5) =>x0 + x1 + x2 + x3 + x4 + x5,
            (double x0, double x1, double x2, double x3, double x4, double x5) =>x0 - x1 - x2 - x3 - x4 - x5,
            (double x0, double x1, double x2, double x3, double x4, double x5) =>x0 * x1 * x2 * x3 * x4 * x5,
            (double x0, double x1, double x2, double x3, double x4, double x5) =>x0/x1/x2/x3/x4/x5,
            (double x0, double x1, double x2, double x3, double x4, double x5) =>Math.Pow(x0, 4)+Math.Pow(x1, 4)+Math.Pow(x2, 4)+Math.Pow(x3, 4)+Math.Pow(x4, 4)+Math.Pow(x5, 4)
        };
        double x0 = 0.5;
        double x1 = 1.0;
        double x2 = 2.0;
        double x3 = 3.0;
        double x4 = 4.0;
        double x5 = 5.0;
        foreach(var f in func)
        {
            double z = Math.Cos(f(x0,x1,x2,x3,x4,x5));
            Console.WriteLine($"Результаты отпераций: {Math.Round(z, 3)}");
        }
    }
}