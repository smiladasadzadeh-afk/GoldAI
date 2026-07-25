#ifndef GOLD_KILLZONE_ENGINE_MQH
#define GOLD_KILLZONE_ENGINE_MQH

class CGoldKillZoneEngine
{
public:

   bool London()
   {
      MqlDateTime tm;
TimeToStruct(TimeTradeServer(), tm);
int h = tm.hour;

      return(h>=7 && h<=10);
   }

   bool NewYork()
   {
      MqlDateTime tm;
TimeToStruct(TimeTradeServer(), tm);
int h = tm.hour;

      return(h>=13 && h<=16);
   }

   bool Active()
   {
      return London() || NewYork();
   }

   int Score()
   {
      if(London())
         return 30;

if(NewYork())
   return 30;

      return -20;
   }

   string Name()
   {
      if(London())
         return "LONDON KZ";

      if(NewYork())
         return "NEW YORK KZ";

      return "OFF";
   }

};

#endif