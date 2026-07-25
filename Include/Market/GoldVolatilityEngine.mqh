#ifndef GOLD_VOLATILITY_ENGINE_MQH
#define GOLD_VOLATILITY_ENGINE_MQH

#include "MarketEngine.mqh"

class CGoldVolatilityEngine
{
private:

   CMarketEngine *Market;

public:

   CGoldVolatilityEngine(CMarketEngine &market)
   {
      Market=&market;
   }

   double CandleSize()
   {
      return Market.High(0)-Market.Low(0);
   }

   double RelativeVolatility()
   {
      double atr=iATR(
         _Symbol,
         PERIOD_CURRENT,
         14
      );

      if(atr<=0)
         return 0;

      return CandleSize()/atr;
   }

   int Score()
   {
      double v=RelativeVolatility();

      if(v>=2.0)
         return 35;

      if(v>=1.5)
         return 25;

      if(v>=1.0)
         return 15;

      if(v>=0.7)
         return 5;

      return -20;
   }

};

#endif