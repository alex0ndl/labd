using System;
public class Program
{
    public static void Main(string[] args)
    {
        long x = 23;
        long y = 0;
        try
        {
            long z0 = x/y;
            long z1 = y/x;
        }
        catch(DivideByZeroException) when (y==0)
        {
            Console.WriteLine("y не должен быть нулевым!!!");
        }
        catch(DivideByZeroException ex)
        {
            Console.WriteLine(ex.Message);
        }
        Console.WriteLine("The END!");
    }
}
    
