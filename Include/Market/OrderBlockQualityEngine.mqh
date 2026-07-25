#ifndef GOLD_ORDERBLOCK_QUALITY_ENGINE_MQH
#define GOLD_ORDERBLOCK_QUALITY_ENGINE_MQH

#include "OrderBlockEngine.mqh"

class COrderBlockQualityEngine
{

private:

   COrderBlockEngine *OB;

public:

   COrderBlockQualityEngine(COrderBlockEngine &engine)
   {
      OB=&engine;
   }

   int Score()
   {

      if(OB.BullishOB() && OB.BearishOB())
         return 35;

      if(OB.BullishOB())
         return 25;

      if(OB.BearishOB())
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