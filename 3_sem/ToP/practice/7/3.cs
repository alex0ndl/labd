using System;
public class Program
{
    public static void Sixth(string data)
    {
        if (int.TryParse(data, out var x))
        {
            Console.WriteLine($"Шестая степень числа x: {Math.Pow(x, 6)}");
        }
        else
        {
            Console.WriteLine("Некорректный ввод!");
        }
    }
    public static void Main(string[] args)
    {
        Sixth("2");
        Sixth("z");
    }
}