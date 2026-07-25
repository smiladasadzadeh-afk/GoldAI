#ifndef GOLD_CHOCH_ENGINE_MQH
#define GOLD_CHOCH_ENGINE_MQH


#include "MarketEngine.mqh"
#include "StructureEngine.mqh"



enum CHoCHDirection
{

CHOCH_NONE,
CHOCH_BULLISH,
CHOCH_BEARISH

};



class CCHoCHEngine
{


private:

CMarketEngine *Market;
CStructureEngine *Structure;



public:


CCHoCHEngine(
CMarketEngine &engine,
CStructureEngine &structure
)
{

Market=&engine;
Structure=&structure;

}



//------------------------
// Detect Change of Character
//------------------------

CHoCHDirection Check()
{


MarketTrend trend =
Structure.GetTrend();



double close =
Market.Close(1);



double lastHigh =
Market.High(5);


double lastLow =
Market.Low(5);



// تغییر از نزولی به صعودی

if(
trend==TREND_BEARISH &&
close > lastHigh
)

return CHOCH_BULLISH;




// تغییر از صعودی به نزولی

if(
trend==TREND_BULLISH &&
close < lastLow
)

return CHOCH_BEARISH;



return CHOCH_NONE;


}



bool Bullish()
{

return Check()==CHOCH_BULLISH;

}



bool Bearish()
{

return Check()==CHOCH_BEARISH;

}



};


#endif