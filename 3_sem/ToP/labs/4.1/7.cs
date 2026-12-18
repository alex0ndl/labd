using System;
class Program
{
    delegate bool divNumb(int num);
    static int CalcRes(int[] nums, divNumb condition)
    {
        int sum = 0;
        foreach (int num in nums)
        {
            if(condition(num))
                sum+=num;
        }
        return sum;
    }
    public static void Main(string[] args)
    {
        int[] nums = new int[6];
        nums = [10,20,30,40,50,60];
        int requireNums = CalcRes(nums, num=>num%10==0);
        Console.WriteLine($"Сумма чисел с полным десятком: {requireNums}");
    }
}