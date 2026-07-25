#ifndef GOLD_SESSION_ENGINE_MQH
#define GOLD_SESSION_ENGINE_MQH

enum GoldSession
{
   SESSION_NONE=0,
   SESSION_ASIA,
   SESSION_LONDON,
   SESSION_NEWYORK,
   SESSION_OVERLAP
};

class CGoldSessionEngine
{

public:

GoldSession Current()
{
   MqlDateTime tm;
   TimeToStruct(TimeTradeServer(), tm);

   int hour = tm.hour;

   if(hour>=0 && hour<7)
      return SESSION_ASIA;

   if(hour>=7 && hour<13)
      return SESSION_LONDON;

   if(hour>=13 && hour<17)
      return SESSION_OVERLAP;

   if(hour>=17 && hour<22)
      return SESSION_NEWYORK;

   return SESSION_NONE;
}

   string Name()
   {

      switch(Current())
      {

         case SESSION_ASIA:
            return "ASIA";

         case SESSION_LONDON:
            return "LONDON";

         case SESSION_OVERLAP:
            return "LONDON + NY";

         case SESSION_NEWYORK:
            return "NEW YORK";

         default:
            return "CLOSED";

      }

   }
   
int Score()
{

   switch(Current())
   {

      case SESSION_ASIA:
         return -10;

      case SESSION_LONDON:
         return 30;

      case SESSION_OVERLAP:
         return 40;

      case SESSION_NEWYORK:
         return 20;

      default:
         return -30;

   }

}
};

#endif