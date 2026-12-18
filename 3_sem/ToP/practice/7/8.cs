using System;
public class Program
{
    public static void Main(string[] args)
    {
        try
        {
            int[] numb = new int[13];
            numb[18]=5;
            Console.WriteLine(numb[18]);
        }
        catch(IndexOutOfRangeException ex)
        {
            Console.WriteLine(ex.Message);
        }
        Console.WriteLine("The END!");
    }
}