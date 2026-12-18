using System;
class Program
{
    // Обобщенный делегат с шестью аргументами
    delegate double Operation<T>(T x0, T x1, T x2, T x3, T x4, T x5);

    // Функции для double
    static double Add(double x0, double x1, double x2, double x3, double x4, double x5)
        => x0 + x1 + x2 + x3 + x4 + x5;

    static double Sub(double x0, double x1, double x2, double x3, double x4, double x5)
        => x0 - x1 - x2 - x3 - x4 - x5;

    static double Multiply(double x0, double x1, double x2, double x3, double x4, double x5)
        => x0 * x1 * x2 * x3 * x4 * x5;

    static double Divide(double x0, double x1, double x2, double x3, double x4, double x5)
        => x0 / x1 / x2 / x3 / x4 / x5;

    static double Power(double x0, double x1, double x2, double x3, double x4, double x5)
        => Math.Pow(x0, 4) + Math.Pow(x1, 4) + Math.Pow(x2, 4)
         + Math.Pow(x3, 4) + Math.Pow(x4, 4) + Math.Pow(x5, 4);


    // Функции для short
    static double Add(short x0, short x1, short x2, short x3, short x4, short x5)
        => x0 + x1 + x2 + x3 + x4 + x5;

    static double Sub(short x0, short x1, short x2, short x3, short x4, short x5)
        => x0 - x1 - x2 - x3 - x4 - x5;

    static double Multiply(short x0, short x1, short x2, short x3, short x4, short x5)
        => (double)x0 * x1 * x2 * x3 * x4 * x5;

    static double Divide(short x0, short x1, short x2, short x3, short x4, short x5)
        => (double)x0 / x1 / x2 / x3 / x4 / x5;

    static double Power(short x0, short x1, short x2, short x3, short x4, short x5)
        => Math.Pow(x0, 4) + Math.Pow(x1, 4) + Math.Pow(x2, 4)
         + Math.Pow(x3, 4) + Math.Pow(x4, 4) + Math.Pow(x5, 4);


    static void Main()
    {
        // Шесть чисел типа double
        Operation<double> op1 = Add;

        double res0 = op1(1, 2, 3, 4, 5, 6);
        op1 = Sub;
        double res1 = op1(1, 2, 3, 4, 5, 6);
        op1 = Multiply;
        double res2 = op1(1, 2, 3, 4, 5, 6);
        op1 = Divide;
        double res3 = op1(1, 2, 3, 4, 5, 6);
        op1 = Power;
        double res4 = op1(1, 2, 3, 4, 5, 6);

        Console.WriteLine("Операции для double:");
        Console.WriteLine($"Результат сложения: {res0}");
        Console.WriteLine($"Результат вычитания: {res1}");
        Console.WriteLine($"Результат умножения: {res2}");
        Console.WriteLine($"Результат деления: {res3}");
        Console.WriteLine($"Результат сложения 4 степеней: {res4}");


        // Шесть чисел типа short
        Operation<short> op2 = Add;

        short a = 1, b = 2, c = 3, d = 4, e = 5, f = 6;

        double res5 = op2(a, b, c, d, e, f);
        op2 = Sub;
        double res6 = op2(a, b, c, d, e, f);
        op2 = Multiply;
        double res7 = op2(a, b, c, d, e, f);
        op2 = Divide;
        double res8 = op2(a, b, c, d, e, f);
        op2 = Power;
        double res9 = op2(a, b, c, d, e, f);

        Console.WriteLine("\nОперации для short:");
        Console.WriteLine($"Результат сложения: {res5}");
        Console.WriteLine($"Результат вычитания: {res6}");
        Console.WriteLine($"Результат умножения: {res7}");
        Console.WriteLine($"Результат деления: {res8}");
        Console.WriteLine($"Результат сложения 4 степеней: {res9}");
    }
}
