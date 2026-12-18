using System;
class Program
{
    public static void Main()
    {
        var add = (double x0, double x1, double x2, double x3, double x4, double x5) =>x0 + x1 + x2 + x3 + x4 + x5;
        var sub = (double x0, double x1, double x2, double x3, double x4, double x5) =>x0 - x1 - x2 - x3 - x4 - x5;
        var mul = (double x0, double x1, double x2, double x3, double x4, double x5) =>x0 * x1 * x2 * x3 * x4 * x5;
        var div = (double x0, double x1, double x2, double x3, double x4, double x5) =>x0/x1/x2/x3/x4/x5;
        var pow = (double x0, double x1, double x2, double x3, double x4, double x5) =>Math.Pow(x0, 4)+Math.Pow(x1, 4)+Math.Pow(x2, 4)+Math.Pow(x3, 4)+Math.Pow(x4, 4)+Math.Pow(x5, 4);
        var lyambdaList = new []
        {
          add,
          sub,
          mul,
          div,
          pow  
        };
        double x0 = 0.5;
        double x1 = 1.0;
        double x2 = 2.0;
        double x3 = 3.0;
        double x4 = 4.0;
        double x5 = 5.0;
        foreach(var f in lyambdaList)
        {
            double z = Math.Cos(f(x0,x1,x2,x3,x4,x5));
            Console.WriteLine($"Результаты отпераций: {Math.Round(z, 3)}");
        }
    }
}