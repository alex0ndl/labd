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
        var CalcRes = (double[] nums) =>
        {
            return (
                add(nums),
                sub(nums),
                mul(nums),
                div(nums),
                pow(nums)
            );
        };
        double z;
        var(res0,res1,res2,res3,res4) = CalcRes([0.5,1.0,2.0,3.0,4.0,5.0]);
        z = Math.Cos(res0);
        Console.WriteLine(Math.Round(z, 3));
        z = Math.Cos(res1);
        Console.WriteLine(Math.Round(z, 3));
        z = Math.Cos(res2);
        Console.WriteLine(Math.Round(z, 3));
        z = Math.Cos(res3);
        Console.WriteLine(Math.Round(z, 3));
        z = Math.Cos(res4);
        Console.WriteLine(Math.Round(z, 3));
    }
}