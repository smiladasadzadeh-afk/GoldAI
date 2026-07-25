#ifndef GOLD_BOS_MQH
#define GOLD_BOS_MQH


class CBOS
{


public:


bool Bullish()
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
3
);



if(high1 > high2)

return true;



return false;


}


};


#endif