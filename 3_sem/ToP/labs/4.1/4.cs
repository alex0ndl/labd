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
            var ops = new[]
            {
                add,
                sub,
                mul,
                div,
                pow
            };
            foreach (var op in ops)
            {
                double res = Math.Cos(op(nums));
                Console.WriteLine(Math.Round(res, 3));
            }
        };
        CalcRes([0.5,1.0,2.0,3.0,4.0,5.0]);
    }
}