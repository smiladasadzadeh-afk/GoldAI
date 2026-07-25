#ifndef GOLD_BRAIN_MQH
#define GOLD_BRAIN_MQH


#include "Decision.mqh"

#include "../Market/StructureEngine.mqh"
#include "../Market/BOSEngine.mqh"
#include "../Market/CHoCHEngine.mqh"
#include "../Market/LiquidityEngine.mqh"
#include "../Market/FVGEngine.mqh"
#include "../Market/OrderBlockEngine.mqh"
#include "../Market/GoldDNAEngine.mqh"
#include "../Market/GoldMemoryEngine.mqh"
class CGoldBrain
{


private:

bool m_initialized;

datetime m_lastUpdate;

int m_score;

int m_sessionScore;

CStructureEngine *Structure;
CBOSEngine *BOS;
CCHoCHEngine *CHoCH;
CLiquidityEngine *Liquidity;
CFVGEngine *FVG;
COrderBlockEngine *OB;
CGoldDNAEngine *GoldDNA;
CGoldMemoryEngine *Memory;




public:


CGoldBrain(
CStructureEngine &structure,
CBOSEngine &bos,
CCHoCHEngine &choch,
CLiquidityEngine &liquidity,
CFVGEngine &fvg,
COrderBlockEngine &ob,
CGoldDNAEngine &goldDNA,
CGoldMemoryEngine &memory
)
{

Structure=&structure;
BOS=&bos;
CHoCH=&choch;
Liquidity=&liquidity;
FVG=&fvg;
OB=&ob;
GoldDNA=&goldDNA;
Memory=&memory;

}




int Score()
{
   int score=0;

   //==============================
   // TREND
   //==============================

   if(Structure.GetTrend()==TREND_BULLISH)
      score+=30;

   if(Structure.GetTrend()==TREND_BEARISH)
      score-=30;

   //==============================
   // BOS
   //==============================

   if(BOS.Bullish())
      score+=20;

   if(BOS.Bearish())
      score-=20;

   //==============================
   // LIQUIDITY
   //==============================

   if(Liquidity.BuySideSweep())
      score+=15;

   if(Liquidity.SellSideSweep())
      score-=15;

   //==============================
   // FVG
   //==============================

   if(FVG.BullishFVG())
      score+=15;

   if(FVG.BearishFVG())
      score-=15;

   //==============================
   // ORDER BLOCK
   //==============================

   if(OB.BullishOB())
      score+=20;

   if(OB.BearishOB())
      score-=20;

   //==============================
   // GOLD DNA
   //==============================

   score+=GoldDNA.Score();

   //==============================
   // MEMORY
   //==============================

   if(Memory.BullBOSAge()<10)
      score+=10;

   if(Memory.BearBOSAge()<10)
      score-=10;

   if(Memory.BullCHoCHAge()<10)
      score+=8;

   if(Memory.BearCHoCHAge()<10)
      score-=8;

   if(Memory.BuySweepAge()<5)
      score+=5;

   if(Memory.SellSweepAge()<5)
      score-=5;

   if(Memory.BullFVGAge()<15)
      score+=5;

   if(Memory.BearFVGAge()<15)
      score-=5;

   if(Memory.BullOBAge()<20)
      score+=7;

   if(Memory.BearOBAge()<20)
      score-=7;

   if(Memory.FakeBreaks()>2)
      score-=15;

   score+=Memory.Strength()/10;

   return score;
}


TradeDecision Decide()
{


int score =
Score();



if(score>=50)
return DECISION_BUY;



if(score<=-50)
return DECISION_SELL;



return DECISION_WAIT;


}



};


#endif