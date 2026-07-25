#ifndef GOLD_STRUCTURE_ENGINE_MQH
#define GOLD_STRUCTURE_ENGINE_MQH


#include "SwingEngine.mqh"


enum MarketTrend
{

TREND_UNKNOWN,
TREND_BULLISH,
TREND_BEARISH,
TREND_RANGE

};



class CStructureEngine
{


private:

CSwingEngine *Swing;


MarketTrend Trend;



public:


CStructureEngine(
CSwingEngine &engine
)
{

Swing=&engine;

Trend=TREND_UNKNOWN;

}



//---------------------
// Detect structure
//---------------------

MarketTrend Analyze()
{


bool high1 =
Swing.IsSwingHigh(3);


bool low1 =
Swing.IsSwingLow(3);



bool high2 =
Swing.IsSwingHigh(8);


bool low2 =
Swing.IsSwingLow(8);



// Bullish structure

if(
high1 &&
low2
)

{

Trend=TREND_BULLISH;

return Trend;

}



// Bearish structure

if(
low1 &&
high2
)

{

Trend=TREND_BEARISH;

return Trend;

}



Trend=TREND_RANGE;


return Trend;


}




MarketTrend GetTrend()
{

return Trend;

}



};


#endif