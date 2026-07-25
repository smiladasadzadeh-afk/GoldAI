#ifndef GOLD_MARKET_ENGINE_MQH
#define GOLD_MARKET_ENGINE_MQH


class CMarketEngine
{


public:


double High(int shift)
{

return iHigh(
_Symbol,
_Period,
shift
);

}



double Low(int shift)
{

return iLow(
_Symbol,
_Period,
shift
);

}



double Open(int shift)
{

return iOpen(
_Symbol,
_Period,
shift
);

}



double Close(int shift)
{

return iClose(
_Symbol,
_Period,
shift
);

}



datetime Time(int shift)
{

return iTime(
_Symbol,
_Period,
shift
);

}



int BarCount()
{

return ::Bars(
_Symbol,
_Period
);

}



};


#endif