using System;
class Program
{
    public static void Main(string[] args)
    {
        var add = (double[] nums) => nums.Aggregate((x0,x1) => x0 + x1);
        var sub = (double[] nums) => nums.Aggregate((x0,x1) => x0 - x1);
        var mul = (double[] nums) => nums.Aggregate((x0,x1) => x0 * x1);
        var div = (double[] nums) => nums.Aggregate((x0,x1) => x0/x1);
        var pow = (double[] nums) => nums.Aggregate(0.0, (x0, x1) => x0 + Math.Pow(x1, 4));
        double z;
        z = Math.Cos(add([0.5,1.0,2.0,3.0,4.0,5.0]));
        Console.WriteLine(Math.Round(z, 3));
        z = Math.Cos(sub([0.5,1.0,2.0,3.0,4.0,5.0]));
        Console.WriteLine(Math.Round(z, 3));
        z = Math.Cos(mul([0.5,1.0,2.0,3.0,4.0,5.0]));
        Console.WriteLine(Math.Round(z, 3));
        z = Math.Cos(div([0.5,1.0,2.0,3.0,4.0,5.0]));
        Console.WriteLine(Math.Round(z, 3));
        z = Math.Cos(pow([0.5,1.0,2.0,3.0,4.0,5.0]));
        Console.WriteLine(Math.Round(z, 3));
    }
}