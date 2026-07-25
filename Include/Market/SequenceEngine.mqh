#ifndef GOLD_SEQUENCE_ENGINE_MQH
#define GOLD_SEQUENCE_ENGINE_MQH

#include "BOSEngine.mqh"
#include "CHoCHEngine.mqh"
#include "LiquidityEngine.mqh"
#include "OrderBlockEngine.mqh"
#include "FVGEngine.mqh"

class CSequenceEngine
{

private:

CBOSEngine *BOS;

CCHoCHEngine *CHoCH;

CLiquidityEngine *Liquidity;

COrderBlockEngine *OB;

CFVGEngine *FVG;

public:

CSequenceEngine(

CBOSEngine &bos,

CCHoCHEngine &choch,

CLiquidityEngine &liquidity,

COrderBlockEngine &ob,

CFVGEngine &fvg)

{

BOS=&bos;

CHoCH=&choch;

Liquidity=&liquidity;

OB=&ob;

FVG=&fvg;

}

bool InstitutionalBuy()
{

return(

Liquidity.SellSideSweep()

&&

CHoCH.Bullish()

&&

BOS.Bullish()

&&

OB.BullishOB()

&&

FVG.BullishFVG()

);

}

bool InstitutionalSell()
{

return(

Liquidity.BuySideSweep()

&&

CHoCH.Bearish()

&&

BOS.Bearish()

&&

OB.BearishOB()

&&

FVG.BearishFVG()

);

}

int Score()
{

if(InstitutionalBuy())

return 50;

if(InstitutionalSell())

return 50;

return -20;

}

string State()
{

if(InstitutionalBuy())

return "BUY SEQUENCE";

if(InstitutionalSell())

return "SELL SEQUENCE";

return "NONE";

}

};

#endif