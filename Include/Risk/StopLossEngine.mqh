#ifndef GOLD_STOPLOSS_ENGINE_MQH
#define GOLD_STOPLOSS_ENGINE_MQH

#include "../Market/MarketEngine.mqh"

class CStopLossEngine
{

private:

   CMarketEngine *Market;

   double BufferPoints;
   double RiskReward;

public:

   CStopLossEngine(
      CMarketEngine &engine,
      double buffer=300   // حدود 3 دلار روی XAU
   )
   {
      Market=&engine;

      BufferPoints=buffer;
      RiskReward=2.0;
   }

   double BuySL()
   {
   
   
   Print("NEW STOPLOSS ENGINE");
   
      double low=Market.Low(5);

      return NormalizeDouble(
         low-(BufferPoints*_Point),
         _Digits
      );
   }

   double SellSL()
   {
   
   
   Print("NEW STOPLOSS ENGINE");
   
   
      double high=Market.High(5);

      return NormalizeDouble(
         high+(BufferPoints*_Point),
         _Digits
      );
   }

   double BuyTP(double entry,double sl)
   {
      double risk=MathAbs(entry-sl);

      return NormalizeDouble(
         entry+(risk*RiskReward),
         _Digits
      );
   }

   double SellTP(double entry,double sl)
   {
      double risk=MathAbs(sl-entry);

      return NormalizeDouble(
         entry-(risk*RiskReward),
         _Digits
      );
   }

   void SetRR(double rr)
   {
      RiskReward=rr;
   }

};

#endif