using System;
public class Program
{
    public static void Main(string[] args)
    {
        try
        {
            long x = 23;
            long y = 0;
            long z = x/y;
            Console.WriteLine($"Деление x на y: {z}");
        }
        catch(DivideByZeroException ex)
        {
            Console.WriteLine($"Возникло исключение {ex.Message}");
        }
        Console.WriteLine("The END!");
    }
}