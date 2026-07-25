#ifndef GOLD_EQUAL_LEVEL_ENGINE_MQH
#define GOLD_EQUAL_LEVEL_ENGINE_MQH

#include "MarketEngine.mqh"

class CEqualLevelEngine
{

private:

   CMarketEngine *Market;

public:

   CEqualLevelEngine(CMarketEngine &market)
   {
      Market=&market;
   }

   bool EqualHigh(int bars=10,double tolerance=0.30)
   {

      for(int i=2;i<bars;i++)
      {
         double h1=Market.High(i);
         double h2=Market.High(i+1);

         if(MathAbs(h1-h2)<=tolerance)
            return true;
      }

      return false;

   }

   bool EqualLow(int bars=10,double tolerance=0.30)
   {

      for(int i=2;i<bars;i++)
      {
         double l1=Market.Low(i);
         double l2=Market.Low(i+1);

         if(MathAbs(l1-l2)<=tolerance)
            return true;
      }

      return false;

   }

   int Score()
   {

      int score=0;

      if(EqualHigh())
         score+=20;

      if(EqualLow())
         score+=20;

      return score;

   }

   string State()
   {

      if(EqualHigh() && EqualLow())
         return "EQH + EQL";

      if(EqualHigh())
         return "EQH";

      if(EqualLow())
         return "EQL";

      return "NONE";

   }

};

#endif