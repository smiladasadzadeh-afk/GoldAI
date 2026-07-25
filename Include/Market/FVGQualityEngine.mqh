#ifndef GOLD_FVG_QUALITY_ENGINE_MQH
#define GOLD_FVG_QUALITY_ENGINE_MQH

#include "FVGEngine.mqh"

class CFVGQualityEngine
{

private:

   CFVGEngine *FVG;

public:

   CFVGQualityEngine(CFVGEngine &engine)
   {
      FVG=&engine;
   }

   int Score()
   {

      if(FVG.BullishFVG() && FVG.BearishFVG())
         return 30;

      if(FVG.BullishFVG())
         return 20;

      if(FVG.BearishFVG())
         return 20;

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