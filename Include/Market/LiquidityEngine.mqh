#ifndef GOLD_LIQUIDITY_ENGINE_MQH
#define GOLD_LIQUIDITY_ENGINE_MQH


#include "MarketEngine.mqh"



enum LiquidityType
{

LIQ_NONE,
LIQ_BUYSIDE,
LIQ_SELLSIDE

};



class CLiquidityEngine
{


private:

CMarketEngine *Market;


double Tolerance;



public:


CLiquidityEngine(
CMarketEngine &engine,
double tolerance=20
)
{

Market=&engine;
Tolerance=tolerance;

}



// Equal High

bool EqualHigh(
int a,
int b
)
{

double h1 =
Market.High(a);


double h2 =
Market.High(b);



if(
MathAbs(h1-h2)
<= Tolerance*_Point*10
)

return true;


return false;

}




// Equal Low

bool EqualLow(
int a,
int b
)
{

double l1 =
Market.Low(a);


double l2 =
Market.Low(b);



if(
MathAbs(l1-l2)
<= Tolerance*_Point*10
)

return true;


return false;

}





// Sweep High

bool BuySideSweep()
{


double high =
Market.High(3);


double current =
Market.High(1);



double close =
Market.Close(1);



if(
current > high &&
close < high
)

return true;



return false;


}





// Sweep Low

bool SellSideSweep()
{


double low =
Market.Low(3);


double current =
Market.Low(1);



double close =
Market.Close(1);



if(
current < low &&
close > low
)

return true;



return false;

}




LiquidityType Detect()
{


if(BuySideSweep())
return LIQ_BUYSIDE;



if(SellSideSweep())
return LIQ_SELLSIDE;



return LIQ_NONE;


}



};


#endif