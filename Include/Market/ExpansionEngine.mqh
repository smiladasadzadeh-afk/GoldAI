#ifndef GOLD_EXPANSION_ENGINE_MQH
#define GOLD_EXPANSION_ENGINE_MQH

#include "MarketEngine.mqh"

class CExpansionEngine
{

private:

   CMarketEngine *Market;

public:

   CExpansionEngine(CMarketEngine &market)
   {
      Market=&market;
   }

   double CandleRange(int shift)
   {
      return Market.High(shift)-Market.Low(shift);
   }

   bool Expansion()
   {

      double r1=CandleRange(1);
      double r2=CandleRange(2);
      double r3=CandleRange(3);

      double avg=(r2+r3)/2.0;

      if(avg<=0)
         return false;

      return (r1>avg*1.5);

   }

   int Score()
   {

      if(Expansion())
         return 30;

      return -10;

   }

   string State()
   {

      if(Expansion())
         return "EXPANSION";

      return "NORMAL";

   }

};

#endif