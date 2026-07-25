#ifndef GOLD_TRADE_FILTER_ENGINE_MQH
#define GOLD_TRADE_FILTER_ENGINE_MQH

class CTradeFilterEngine
{

public:

bool AllowTrade(

int score,

int trendScore,

int liquidityScore,

int orderBlockScore,

int fvgScore,

int newsScore

)
{

if(newsScore < 0)
   return false;

if(score < 40)
   return false;

if(trendScore < 10)
   return false;

if(liquidityScore < 10)
   return false;

if(orderBlockScore < 10)
   return false;

if(fvgScore < 10)
   return false;

return true;

}

};

#endif