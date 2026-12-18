using System;
public delegate void AccountHandler(string message);
public class Account
{
    private int counter;
    double sum;
    AccountHandler? taken;
    public Account(double sum) => this.sum = sum;
    public void RegisterHandler(AccountHandler del)
    {
        taken = del;
    }
    public void Add(double sum)
    {
        this.sum+=sum;
        taken?.Invoke($"Счет пополнен на {sum} рублей. Баланс {this.sum} рублей");
    }
    public void Take(double sum)
    {
        if (this.sum >= sum)
        {
            this.sum-=sum;
            taken?.Invoke($"Со счета списано {sum} рублей. Баланс {this.sum} рублей");
            counter++;
        }
        else
        {
            taken?.Invoke($"Недостаточно средств для снятия. Баланс {this.sum} рублей");
        }
    }
    public void Take_Counter() => Console.WriteLine($"Количество транзакций снятия: {counter}");
}
public class Program
{
    public static void Main(string[] args)
    {
        Account test = new(5500.00);
        test.RegisterHandler(PrintTransctionMessage);
        test.Take(150.67);
        test.Take(589.54);
        test.Take(1200.89);
        void PrintTransctionMessage(string message) => Console.WriteLine(message);
        test.Take_Counter();
    }
}