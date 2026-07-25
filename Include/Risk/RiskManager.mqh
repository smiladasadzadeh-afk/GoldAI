#ifndef GOLD_RISK_MQH
#define GOLD_RISK_MQH


class CRiskManager
{


public:


double GetLot(double riskPercent)
{


double balance =
AccountInfoDouble(
ACCOUNT_BALANCE
);



double riskMoney =
balance * riskPercent / 100;



double lot =
riskMoney / 1000;



if(lot < 0.01)
lot = 0.01;



return NormalizeDouble(
lot,
2
);


}


};


#endif