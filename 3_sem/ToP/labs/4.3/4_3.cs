using System;

namespace Lab43
{
    // Базовый класс «Магазин»
    class Shop
    {
        private string name;
        private string owner;
        private string city;
        private int employees;
        private double revenue;

        public static string Country = "Россия";
        public static string Currency = "руб.";
        public static int MaxEmployees = 500;
        public static int Count = 0;

        public string Name { get { return name; } set { name = value; } }
        public string Owner { get { return owner; } set { owner = value; } }
        public string City { get { return city; } set { city = value; } }
        public int Employees
        {
            get { return employees; }
            set { employees = (value >= 0 && value <= MaxEmployees) ? value : employees; }
        }
        public double Revenue { get { return revenue; } set { revenue = value >= 0 ? value : revenue; } }

        public Shop()
        {
            name = "Без названия";
            owner = "Не указан";
            city = "Не указан";
            employees = 0;
            revenue = 0;
            Count++;
        }

        public Shop(string name, string owner) : this()
        {
            this.name = name;
            this.owner = owner;
        }

        public Shop(string name, string owner, string city, int employees, double revenue) : this(name, owner)
        {
            this.city = city;
            Employees = employees;
            Revenue = revenue;
        }

        public virtual void Print()
        {
            Console.WriteLine($"Магазин: {Name}, владелец: {Owner}, город: {City}, " +
                              $"сотрудников: {Employees}, выручка: {Revenue} {Currency}");
        }

        public void HireEmployee()
        {
            Employees++;
        }
    }

    // Интерфейс «Стационарный магазин»
    interface IStationaryShop
    {
        static int MaxArea = 10000;
        static int MaxFloors = 5;
        static int MaxCashDesks = 50;
        static int StationaryCount = 0;

        string Address { get; set; }
        double Area { get; set; }
        int Floors { get; set; }
        int CashDesks { get; set; }
        string WorkHours { get; set; }

        void PrintStationary();
        void AddCashDesk();
    }

    // Интерфейс «Онлайн-магазин»
    interface IOnlineShop
    {
        static int MaxProducts = 100000;
        static double MaxDeliveryCost = 5000;
        static int MaxDeliveryDays = 30;
        static int OnlineCount = 0;

        string Website { get; set; }
        int ProductsCount { get; set; }
        double DeliveryCost { get; set; }
        int DeliveryDays { get; set; }
        int Visitors { get; set; }

        void PrintOnline();
        void AddVisitor();
    }

    // Класс-потомок: магазин с торговым залом и сайтом
    class HybridShop : Shop, IStationaryShop, IOnlineShop
    {
        private string address;
        private double area;
        private int floors;
        private int cashDesks;
        private string workHours;

        private string website;
        private int productsCount;
        private double deliveryCost;
        private int deliveryDays;
        private int visitors;

        public string Address { get { return address; } set { address = value; } }
        public double Area
        {
            get { return area; }
            set { area = (value > 0 && value <= IStationaryShop.MaxArea) ? value : area; }
        }
        public int Floors
        {
            get { return floors; }
            set { floors = (value > 0 && value <= IStationaryShop.MaxFloors) ? value : floors; }
        }
        public int CashDesks
        {
            get { return cashDesks; }
            set { cashDesks = (value > 0 && value <= IStationaryShop.MaxCashDesks) ? value : cashDesks; }
        }
        public string WorkHours { get { return workHours; } set { workHours = value; } }

        public string Website { get { return website; } set { website = value; } }
        public int ProductsCount
        {
            get { return productsCount; }
            set { productsCount = (value >= 0 && value <= IOnlineShop.MaxProducts) ? value : productsCount; }
        }
        public double DeliveryCost
        {
            get { return deliveryCost; }
            set { deliveryCost = (value >= 0 && value <= IOnlineShop.MaxDeliveryCost) ? value : deliveryCost; }
        }
        public int DeliveryDays
        {
            get { return deliveryDays; }
            set { deliveryDays = (value > 0 && value <= IOnlineShop.MaxDeliveryDays) ? value : deliveryDays; }
        }
        public int Visitors { get { return visitors; } set { visitors = value >= 0 ? value : visitors; } }

        public HybridShop(string name, string owner, string city, int employees, double revenue,
                          string address, double area, int floors, int cashDesks, string workHours,
                          string website, int productsCount, double deliveryCost, int deliveryDays, int visitors)
            : base(name, owner, city, employees, revenue)
        {
            Address = address;
            Area = area;
            Floors = floors;
            CashDesks = cashDesks;
            WorkHours = workHours;
            Website = website;
            ProductsCount = productsCount;
            DeliveryCost = deliveryCost;
            DeliveryDays = deliveryDays;
            Visitors = visitors;
            IStationaryShop.StationaryCount++;
            IOnlineShop.OnlineCount++;
        }

        public void PrintStationary()
        {
            Console.WriteLine($"Торговый зал: {Address}, площадь: {Area} кв.м, этажей: {Floors}, " +
                              $"касс: {CashDesks}, режим работы: {WorkHours}");
        }

        public void PrintOnline()
        {
            Console.WriteLine($"Онлайн-магазин: {Website}, товаров: {ProductsCount}, " +
                              $"доставка: {DeliveryCost} {Currency} на {DeliveryDays} дн., посетителей: {Visitors}");
        }

        public void AddCashDesk()
        {
            CashDesks++;
        }

        public void AddVisitor()
        {
            Visitors++;
        }

        public override void Print()
        {
            base.Print();
            PrintStationary();
            PrintOnline();
        }
    }

    class Program
    {
        static void Main(string[] args)
        {
            Console.OutputEncoding = System.Text.Encoding.UTF8;

            // Объекты базового класса
            Shop s1 = new Shop();
            Shop s2 = new Shop("Продукты", "Иванов И.И.");
            Shop s3 = new Shop("Электроника", "Петров П.П.", "Рязань", 25, 1500000);

            s1.Print();
            s2.Print();
            s3.Print();
            s3.HireEmployee();
            s3.Print();
            Console.WriteLine($"Создано объектов Shop: {Shop.Count}");
            Console.WriteLine();

            // Объекты класса-потомка
            HybridShop h1 = new HybridShop("Техномир", "Сидоров С.С.", "Рязань", 40, 8200000,
                "ул. Новая, 12", 1800, 2, 8, "9:00-21:00",
                "technomir.ru", 12000, 300, 5, 1500);
            HybridShop h2 = new HybridShop("Книжный мир", "Орлова О.О.", "Москва", 15, 2300000,
                "ул. Тверская, 7", 400, 1, 3, "10:00-20:00",
                "knigmir.ru", 8000, 150, 3, 900);
            HybridShop h3 = new HybridShop("Спорттовары", "Кузнецов К.К.", "Тула", 22, 3100000,
                "пр. Ленина, 30", 950, 2, 5, "9:00-22:00",
                "sportshop.ru", 5000, 250, 7, 2100);

            h1.Print();
            h1.AddCashDesk();
            h1.AddVisitor();
            h1.HireEmployee();
            h1.Print();
            h2.Print();
            h3.Print();
            h3.PrintStationary();
            h3.PrintOnline();

            Console.WriteLine();
            Console.WriteLine($"Всего объектов Shop: {Shop.Count}");
            Console.WriteLine($"Стационарных магазинов: {IStationaryShop.StationaryCount}");
            Console.WriteLine($"Онлайн-магазинов: {IOnlineShop.OnlineCount}");
        }
    }
}
