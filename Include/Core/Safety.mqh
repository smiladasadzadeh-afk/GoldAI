#ifndef GOLD_SAFETY_MQH
#define GOLD_SAFETY_MQH


class CSafety
{


public:


bool AllowTrade()
{


// محدودیت تعداد معاملات باز

if(
PositionsTotal() >= 3
)

return false;



return true;


}


};


#endif