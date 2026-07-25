#ifndef GOLD_ORDERBLOCK_ENGINE_MQH
#define GOLD_ORDERBLOCK_ENGINE_MQH


#include "MarketEngine.mqh"



enum OBType
{

OB_NONE,
OB_BULLISH,
OB_BEARISH

};



class COrderBlockEngine
{


private:

CMarketEngine *Market;



public:


COrderBlockEngine(
CMarketEngine &engine
)
{

Market=&engine;

}




// Bullish OB
// آخرین کندل نزولی قبل از حرکت بالا


bool BullishOB(int shift=1)
{


double open =
Market.Open(shift+1);


double close =
Market.Close(shift+1);


double nextClose =
Market.Close(shift);



if(
close < open &&
nextClose > close
)

return true;


return false;

}




// Bearish OB

bool BearishOB(int shift=1)
{


double open =
Market.Open(shift+1);


double close =
Market.Close(shift+1);


double nextClose =
Market.Close(shift);



if(
close > open &&
nextClose < close
)

return true;


return false;

}




OBType Detect(int shift=1)
{


if(BullishOB(shift))
return OB_BULLISH;



if(BearishOB(shift))
return OB_BEARISH;



return OB_NONE;


}



};


#endif