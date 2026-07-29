#ifndef GOLD_DASHBOARD_TRADE_MQH
#define GOLD_DASHBOARD_TRADE_MQH

class CDashboardTrade
{

private:

int m_positions;

int m_buyPositions;
int m_sellPositions;

double m_dailyLoss;

double m_winRate;
double m_profitFactor;


double m_lot;

double m_sl;

double m_tp;

double m_floating;

double m_daily;

double m_drawdown;

string m_signal;

public:

CDashboardTrade()
{
   Reset();
}

void Reset()
{

m_buyPositions=0;
m_sellPositions=0;

m_dailyLoss=0;

m_winRate=0;
m_profitFactor=0;

   m_positions=0;

   m_lot=0;

   m_sl=0;

   m_tp=0;

   m_floating=0;

   m_daily=0;

   m_drawdown=0;

   m_signal="WAIT";
}

void SetPositions(int v){m_positions=v;}
void SetBuyPositions(int v){m_buyPositions=v;}
void SetSellPositions(int v){m_sellPositions=v;}

void SetDailyLoss(double v){m_dailyLoss=v;}

void SetWinRate(double v){m_winRate=v;}
void SetProfitFactor(double v){m_profitFactor=v;}

void SetLot(double v){m_lot=v;}
void SetSL(double v){m_sl=v;}
void SetTP(double v){m_tp=v;}
void SetFloating(double v){m_floating=v;}
void SetDaily(double v){m_daily=v;}
void SetDrawdown(double v){m_drawdown=v;}
void SetSignal(string v){m_signal=v;}

int Positions(){return m_positions;}
int BuyPositions(){return m_buyPositions;}
int SellPositions(){return m_sellPositions;}

double DailyLoss(){return m_dailyLoss;}

double WinRate(){return m_winRate;}
double ProfitFactor(){return m_profitFactor;}

double Lot(){return m_lot;}
double SL(){return m_sl;}
double TP(){return m_tp;}
double Floating(){return m_floating;}
double Daily(){return m_daily;}
double Drawdown(){return m_drawdown;}
string Signal(){return m_signal;}

};

#endif