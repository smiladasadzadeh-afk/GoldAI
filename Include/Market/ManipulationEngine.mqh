#ifndef GOLD_MANIPULATION_ENGINE_MQH
#define GOLD_MANIPULATION_ENGINE_MQH

#include "MarketEngine.mqh"

class CManipulationEngine
{

private:

   CMarketEngine *Market;

public:

   CManipulationEngine(
      CMarketEngine &market)
   {
      Market=&market;
   }

   bool BullishTrap()
   {

      double h1=Market.High(1);
      double h2=Market.High(2);

      double c1=Market.Close(1);

      if(h1>h2 && c1<h2)
         return true;

      return false;

   }

   bool BearishTrap()
   {

      double l1=Market.Low(1);
      double l2=Market.Low(2);

      double c1=Market.Close(1);

      if(l1<l2 && c1>l2)
         return true;

      return false;

   }

   int Score()
   {

      if(BullishTrap())
         return -25;

      if(BearishTrap())
         return 25;

      return 0;

   }

   string State()
   {

      if(BullishTrap())
         return "BULL TRAP";

      if(BearishTrap())
         return "BEAR TRAP";

      return "NORMAL";

   }

};

#endif