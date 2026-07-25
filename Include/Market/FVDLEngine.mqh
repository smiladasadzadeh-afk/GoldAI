#ifndef GOLD_FVDL_ENGINE_MQH
#define GOLD_FVDL_ENGINE_MQH

#include "MarketEngine.mqh"
#include "LiquidityEngine.mqh"
#include "FVGEngine.mqh"
#include "OrderBlockEngine.mqh"

class CFVDLEngine
{

private:

   CMarketEngine *Market;
   CLiquidityEngine *Liquidity;
   CFVGEngine *FVG;
   COrderBlockEngine *OB;

public:

   CFVDLEngine(
      CMarketEngine &market,
      CLiquidityEngine &liquidity,
      CFVGEngine &fvg,
      COrderBlockEngine &ob)
   {
      Market=&market;
      Liquidity=&liquidity;
      FVG=&fvg;
      OB=&ob;
   }

   bool Bullish()
   {

      if(!Liquidity.SellSideSweep())
         return false;

      if(!FVG.BullishFVG())
         return false;

      if(!OB.BullishOB())
         return false;

      return true;

   }

   bool Bearish()
   {

      if(!Liquidity.BuySideSweep())
         return false;

      if(!FVG.BearishFVG())
         return false;

      if(!OB.BearishOB())
         return false;

      return true;

   }

   int Score()
   {

      if(Bullish())
         return 40;

      if(Bearish())
         return 40;

      return -15;

   }

   string State()
   {

      if(Bullish())
         return "BULLISH";

      if(Bearish())
         return "BEARISH";

      return "NONE";

   }

};

#endif