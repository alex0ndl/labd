using System;

namespace Lab42
{
    class Star
    {
        public delegate void StarHandler(string message);

        public string Name { get; set; }
        public string Constellation { get; set; }
        public double Temperature { get; set; }
        public double Mass { get; set; }

        public event StarHandler Notify;

        public Star(string name, string constellation, double temperature, double mass)
        {
            Name = name;
            Constellation = constellation;
            Temperature = temperature;
            Mass = mass;
        }

        public void OnNotify(string message)
        {
            Notify?.Invoke(message);
        }

        public void Observe()
        {
            OnNotify($"Звезда {Name} (созвездие {Constellation}) обнаружена в телескоп");
        }

        public void ChangeTemperature(double newTemperature)
        {
            double oldTemperature = Temperature;
            Temperature = newTemperature;
            OnNotify($"Температура звезды {Name} изменилась с {oldTemperature} К на {newTemperature} К");
        }

        public void Explode()
        {
            OnNotify($"Звезда {Name} массой {Mass} M☉ взорвалась как сверхновая");
        }
    }

    class Program
    {
        static void Handler1(string message)
        {
            Console.WriteLine($"Информация:\n {message}");
        }

        static void Handler2(string message)
        {
            Console.WriteLine($"Доп-ой обработчик:\n {message}");
        }

        static void Main(string[] args)
        {
            Console.OutputEncoding = System.Text.Encoding.UTF8;

            Star star = new Star("Бетельгейзе", "Орион", 3500, 18);
            star.Notify += Handler1;
            star.Notify += Handler2;
            star.Observe();
            star.Notify -= Handler2;

            star.ChangeTemperature(3600);
            star.Explode();

            star.Notify -= Handler1;
            star.Observe();
        }
    }
}
