#ifndef GOLD_LIQUIDITY_QUALITY_ENGINE_MQH
#define GOLD_LIQUIDITY_QUALITY_ENGINE_MQH

#include "LiquidityEngine.mqh"

class CLiquidityQualityEngine
{

private:

   CLiquidityEngine *Liquidity;

public:

   CLiquidityQualityEngine(CLiquidityEngine &engine)
   {
      Liquidity=&engine;
   }

   int Score()
   {

      if(Liquidity.BuySideSweep() &&
         Liquidity.SellSideSweep())
         return 35;

      if(Liquidity.BuySideSweep())
         return 25;

      if(Liquidity.SellSideSweep())
         return 25;

      return -10;

   }

   string Quality()
   {

      int s=Score();

      if(s>=30)
         return "HIGH";

      if(s>=20)
         return "MEDIUM";

      return "LOW";

   }

};

#endif