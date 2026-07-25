#ifndef GOLD_ENTRY_MQH
#define GOLD_ENTRY_MQH


#include <Trade/Trade.mqh>


class CEntry
{

private:

CTrade trade;


public:


void Buy(
double lot
)
{


double ask =
SymbolInfoDouble(
_Symbol,
SYMBOL_ASK
);



double sl =
ask - 200 * _Point;



double tp =
ask + 400 * _Point;



trade.Buy(
lot,
_Symbol,
ask,
sl,
tp,
"GoldAI BUY"
);



}


};


#endif