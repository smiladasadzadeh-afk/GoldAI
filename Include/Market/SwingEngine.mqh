#ifndef GOLD_SWING_ENGINE_MQH
#define GOLD_SWING_ENGINE_MQH


#include "MarketEngine.mqh"


class CSwingEngine
{


private:

CMarketEngine *Market;


int LeftBars;
int RightBars;



public:


CSwingEngine(
CMarketEngine &engine,
int left=3,
int right=3
)
{

Market=&engine;

LeftBars=left;
RightBars=right;

}



//---------------------------
// Swing High
//---------------------------

bool IsSwingHigh(int index)
{


double current =
Market.High(index);



for(int i=1;i<=LeftBars;i++)
{

if(
Market.High(index+i) >= current
)

return false;

}



for(int i=1;i<=RightBars;i++)
{

if(
Market.High(index-i) > current
)

return false;

}


return true;


}



//---------------------------
// Swing Low
//---------------------------

bool IsSwingLow(int index)
{


double current =
Market.Low(index);



for(int i=1;i<=LeftBars;i++)
{

if(
Market.Low(index+i) <= current
)

return false;

}



for(int i=1;i<=RightBars;i++)
{

if(
Market.Low(index-i) < current
)

return false;

}


return true;


}



};


#endif