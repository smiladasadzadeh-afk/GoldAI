#ifndef GOLD_BOS_ENGINE_MQH
#define GOLD_BOS_ENGINE_MQH


#include "MarketEngine.mqh"
#include "StructureEngine.mqh"



enum BOSDirection
{

BOS_NONE,
BOS_BULLISH,
BOS_BEARISH

};



class CBOSEngine
{


private:


CMarketEngine *Market;

CStructureEngine *Structure;



public:



CBOSEngine(
CMarketEngine &engine,
CStructureEngine &structure
)
{

Market=&engine;
Structure=&structure;

}




BOSDirection Check()
{


MarketTrend trend =
Structure.GetTrend();



// آخرین قیمت بسته شده

double close =
Market.Close(1);



// سطح بررسی

double previousHigh =
Market.High(5);


double previousLow =
Market.Low(5);




// Bullish BOS

if(
trend==TREND_BULLISH &&
close > previousHigh
)

return BOS_BULLISH;




// Bearish BOS

if(
trend==TREND_BEARISH &&
close < previousLow
)

return BOS_BEARISH;



return BOS_NONE;


}



bool Bullish()
{

return Check()==BOS_BULLISH;

}



bool Bearish()
{

return Check()==BOS_BEARISH;

}



};


#endif