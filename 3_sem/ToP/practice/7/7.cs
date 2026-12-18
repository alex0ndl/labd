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
        catch(Exception ex)
        {
            Console.WriteLine("Исключение: "+ex.Message);
            Console.WriteLine("Метод: "+ex.TargetSite);
            Console.WriteLine("Трассировка стека: "+ex.StackTrace);
        }
        Console.WriteLine("The END!");
    }
}