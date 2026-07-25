#ifndef GOLD_DASHBOARD_ACCOUNT_MQH
#define GOLD_DASHBOARD_ACCOUNT_MQH

class CDashboardAccount
{

private:

double m_balance;

double m_equity;

double m_margin;

double m_freeMargin;

double m_marginLevel;

double m_floating;

double m_daily;

double m_drawdown;

double m_profitFactor;

double m_winRate;

double m_risk;

double m_exposure;

bool m_recovery;

bool m_safe;

string m_health;

double m_profit;

public:

CDashboardAccount()
{

Reset();

}

void Reset()
{

m_balance=0;

m_equity=0;

m_margin=0;

m_freeMargin=0;

m_marginLevel=0;

m_floating=0;

m_daily=0;

m_drawdown=0;

m_profitFactor=0;

m_winRate=0;

m_risk=0;

m_exposure=0;

m_profit=0;

m_recovery=false;

m_safe=true;

m_health="UNKNOWN";

}

void SetBalance(double value){m_balance=value;}

void SetEquity(double value){m_equity=value;}

void SetMargin(double value){m_margin=value;}

void SetFreeMargin(double value){m_freeMargin=value;}

void SetMarginLevel(double value){m_marginLevel=value;}

void SetFloating(double value){m_floating=value;}

void SetDaily(double value){m_daily=value;}

void SetDrawdown(double value){m_drawdown=value;}

void SetProfitFactor(double value){m_profitFactor=value;}

void SetWinRate(double value){m_winRate=value;}

void SetRisk(double value){m_risk=value;}

void SetExposure(double value){m_exposure=value;}

void SetRecovery(bool value){m_recovery=value;}

void SetSafe(bool value){m_safe=value;}

void SetHealth(string value){m_health=value;}

void SetProfit(double value){m_profit=value;}

double Balance(){return m_balance;}

double Equity(){return m_equity;}

double Margin(){return m_margin;}

double FreeMargin(){return m_freeMargin;}

double MarginLevel(){return m_marginLevel;}

double Floating(){return m_floating;}

double Daily(){return m_daily;}

double Drawdown(){return m_drawdown;}

double ProfitFactor(){return m_profitFactor;}

double WinRate(){return m_winRate;}

double Risk(){return m_risk;}

double Exposure(){return m_exposure;}

bool Recovery(){return m_recovery;}

bool Safe(){return m_safe;}

double Profit(){return m_profit;}

string Health(){return m_health;}

};

#endif