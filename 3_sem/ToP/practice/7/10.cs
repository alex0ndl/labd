using System;
class Program
{
    public static void Main(string[] args)
    {
        try
        {
            Console.WriteLine("Введите имя: ");
            string? name = Console.ReadLine();
            if(name == null || name.Length<5)
            {
                throw new Exception("Длина имени меньше 5 символов");
            }
            else
            {
                Console.WriteLine("Введено имя: "+name);
            }
        }
        catch(Exception ex)
        {
            Console.WriteLine(ex.Message);
        }
    }
}