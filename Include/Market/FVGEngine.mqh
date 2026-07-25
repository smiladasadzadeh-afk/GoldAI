#ifndef GOLD_FVG_ENGINE_MQH
#define GOLD_FVG_ENGINE_MQH


#include "MarketEngine.mqh"


enum FVGType
{

FVG_NONE,
FVG_BULLISH,
FVG_BEARISH

};



class CFVGEngine
{


private:

CMarketEngine *Market;


public:


CFVGEngine(
CMarketEngine &engine
)
{

Market=&engine;

}



// Bullish FVG

bool BullishFVG(int shift=1)
{

double highOld =
Market.High(shift+2);


double lowNew =
Market.Low(shift);



if(
lowNew > highOld
)

return true;


return false;

}



// Bearish FVG

bool BearishFVG(int shift=1)
{

double lowOld =
Market.Low(shift+2);


double highNew =
Market.High(shift);



if(
highNew < lowOld
)

return true;


return false;

}



FVGType Detect(int shift=1)
{


if(BullishFVG(shift))
return FVG_BULLISH;



if(BearishFVG(shift))
return FVG_BEARISH;



return FVG_NONE;

}



};


#endif