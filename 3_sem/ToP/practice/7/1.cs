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
        catch
        {
            Console.WriteLine("Возникла ошибка!");
        }
        finally
        {
            Console.WriteLine("Возможно Вы поделили на 0!");
        }
        Console.WriteLine("The END!");
    }
}