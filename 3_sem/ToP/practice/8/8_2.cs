using System;
class Program
{
    delegate double Operation(double x0, double x1, double x2, double x3, double x4, double x5);
    static double Add(double x0, double x1, double x2, double x3, double x4, double x5) =>x0 + x1 + x2 + x3 + x4 + x5;
    static double Sub(double x0, double x1, double x2, double x3, double x4, double x5) =>x0 - x1 - x2 - x3 - x4 - x5;
    static double Multiply(double x0, double x1, double x2, double x3, double x4, double x5) =>x0 * x1 * x2 * x3 * x4 * x5;
    static double Divide(double x0, double x1, double x2, double x3, double x4, double x5) =>x0/x1/x2/x3/x4/x5;
    static double Power(double x0, double x1, double x2, double x3, double x4, double x5) =>Math.Pow(x0, 4)+Math.Pow(x1, 4)+Math.Pow(x2, 4)+Math.Pow(x3, 4)+Math.Pow(x4, 4)+Math.Pow(x5, 4);
    static void Main(string[] args)
    {
        Operation test = Add;
        double res0 = test(1, 2, 3, 4, 5, 6);
        test = Sub;
        double res1 = test(1, 2, 3, 4, 5, 6);
        test = Multiply;
        double res2 = test(1, 2, 3, 4, 5, 6);
        test = Divide;
        double res3 = test(1, 2, 3, 4, 5, 6);
        test = Power;
        double res4 = test(1, 2, 3, 4, 5, 6);
        Console.WriteLine($"Результат сложения: {res0}");
        Console.WriteLine($"Результат вычитания: {res1}");
        Console.WriteLine($"Результат умножения: {res2}");
        Console.WriteLine($"Результат деления: {res3}");
        Console.WriteLine($"Результат сложения 4 степеней: {res4}");
    }
}