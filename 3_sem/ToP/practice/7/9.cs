using System;
public class Program
{
    public static void Main(string[] args)
    {
        try
        {
            object num = "пять";
            int n = (int)num;
            long x = 23;
            long y = 0;
            long z = x/y;
            int[] numb = new int[13];
            numb[18]=5;
            Console.WriteLine($"Результаты: {numb[18]}");
        }
        catch(DivideByZeroException)
        {
            Console.WriteLine("Возникло исключение DivideByZeroException");
        }
        catch(IndexOutOfRangeException ex)
        {
            Console.WriteLine(ex.Message);
        }
        catch(Exception ex)
        {
            Console.WriteLine($"Исключение: {ex.Message}");
        }
        Console.WriteLine("The END!");
    }
}
