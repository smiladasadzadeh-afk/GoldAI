#ifndef GOLD_TREND_QUALITY_ENGINE_MQH
#define GOLD_TREND_QUALITY_ENGINE_MQH

#include "StructureEngine.mqh"
#include "BOSEngine.mqh"
#include "CHoCHEngine.mqh"

class CTrendQualityEngine
{

private:

CStructureEngine *Structure;
CBOSEngine *BOS;
CCHoCHEngine *CHoCH;

public:

CTrendQualityEngine(
   CStructureEngine &structure,
   CBOSEngine &bos,
   CCHoCHEngine &choch
)
{
   Structure=&structure;
   BOS=&bos;
   CHoCH=&choch;
}
   int Score()
   {

      int score=0;

      if(Structure.GetTrend()==TREND_BULLISH)
         score+=20;

      if(Structure.GetTrend()==TREND_BEARISH)
         score+=20;

      if(BOS.Bullish())
         score+=15;

      if(BOS.Bearish())
         score+=15;

      if(CHoCH.Bullish())
         score+=10;

      if(CHoCH.Bearish())
         score+=10;

      return score;

   }

   string Quality()
   {

      int s=Score();

      if(s>=45)
         return "STRONG";

      if(s>=25)
         return "MEDIUM";

      return "WEAK";

   }

};

#endif