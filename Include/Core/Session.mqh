#ifndef GOLD_SESSION_MQH
#define GOLD_SESSION_MQH


class CSession
{


public:


bool Allowed()
{


MqlDateTime t;

TimeToStruct(
TimeCurrent(),
t
);



if(
t.hour>=8 &&
t.hour<=20
)

return true;



return false;


}


};


#endif