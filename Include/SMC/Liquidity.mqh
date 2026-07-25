#ifndef GOLD_LIQUIDITY_MQH
#define GOLD_LIQUIDITY_MQH


class CLiquidity
{


public:


bool SweepUp()
{


double high1 =
iHigh(
_Symbol,
PERIOD_M15,
1
);



double high2 =
iHigh(
_Symbol,
PERIOD_M15,
2
);



double current =
iHigh(
_Symbol,
PERIOD_M15,
0
);



if(
current > high2 &&
high1 < high2
)

return true;



return false;


}



};


#endif