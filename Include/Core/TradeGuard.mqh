#ifndef GOLD_TRADE_GUARD_MQH
#define GOLD_TRADE_GUARD_MQH


#include <Trade/PositionInfo.mqh>


class CTradeGuard
{


private:

CPositionInfo Position;

datetime LastTradeTime;

int CoolDownMinutes;



public:


CTradeGuard(int minutes=30)
{

LastTradeTime=0;
CoolDownMinutes=minutes;

}




bool HasOpenPosition()
{


if(Position.Select(_Symbol))
return true;


return false;

}





bool Allowed()
{


if(HasOpenPosition())
return false;



if(
TimeCurrent()-LastTradeTime
<
CoolDownMinutes*60
)

return false;



return true;

}




void MarkTrade()
{

LastTradeTime=TimeCurrent();

}



};


#endif