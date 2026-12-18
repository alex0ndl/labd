using System;
class Market
{
    protected string name = ""; //наименование магазина
    protected int personal; //количество сотрудников
    protected double rate; //средняя оценка клиентов по 10 бальной шкале 
    protected int order; //количество продаж за год
    protected string bossName = ""; //имя управляющего
    public static int count;
    public static int minQUA = 1;
    public string Name
    {
        set{name=value;}
        get{return name;}
    }
    public int Personal
    {
        set
        {
            if (personal>=minQUA)
                personal=value;
        }
        get{return personal;}
    }
    public double Rate
    {
        set
        {
            if (value<1.0)
                throw new MarketException("Слишком низкий рейтинг");
            else
                rate=value;
        }
        get{return rate;}
    }
    public int Order
    {
        set{order=value;}
        get{return order;}
    }
    public string BossName
    {
        set{bossName=value;}
        get{return bossName;}
    }
    public static int Count
    {
        get{return count;}
    }
    public Market(string name)
    {
        this.name = name;
        ++count;
    }
    public Market(string name, int personal):this(name)
    {
        if (personal >= minQUA)
            this.personal = personal;
    }
    public Market(string name, int personal, double rate, int order, string bossName):this(name,personal)
    {
        this.rate=rate;
        this.order = order;
        this.bossName = bossName;
    }
    public virtual void Print()
    {
        Console.WriteLine($"Название магазина: {name}");
        Console.WriteLine($"Количество сотрудников: {personal}");
    }
    public void Printf()
    {
        Print();
        Console.WriteLine($"Средняя оценка: {rate}");
        Console.WriteLine($"Количество продаж в год: {order}");
        Console.WriteLine($"Имя управляющего: {bossName}\n");
    }
    public void personalInc()
    {
        personal++;
    }
}
class MarketException:Exception
{
    public MarketException(string message)
        :base(message){}
}
class Program
{
    public static void Main()
    {
        Market m0 = new Market("ООО Тмыв денег", 11);
        try
        {
            m0.Rate=0.15;
        }
        catch(MarketException ex)
        {
            Console.WriteLine(ex.Message);
        }
        Market m1 = new Market("Ozon", 53000, 9.78, 311000000, "Ольга Юрьевна Окмянская");
        Market m2 = new ("Красное & Белое", 155000, 7.67, 287000000, "Сергей Петрович Студенников");
        Market m3 = new Market("Яндекс Маркет", 27000, 8.95, 18000000, "Алексей Валерьевич Шлюнкин");
        m0.Printf();
        m1.Printf();
        m2.Printf();
        m3.Printf();
    }
}