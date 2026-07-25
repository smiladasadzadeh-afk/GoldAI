#ifndef GOLD_DASHBOARD_TRADE_MQH
#define GOLD_DASHBOARD_TRADE_MQH

class CDashboardTrade
{

private:

int m_positions;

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
void SetLot(double v){m_lot=v;}
void SetSL(double v){m_sl=v;}
void SetTP(double v){m_tp=v;}
void SetFloating(double v){m_floating=v;}
void SetDaily(double v){m_daily=v;}
void SetDrawdown(double v){m_drawdown=v;}
void SetSignal(string v){m_signal=v;}

int Positions(){return m_positions;}
double Lot(){return m_lot;}
double SL(){return m_sl;}
double TP(){return m_tp;}
double Floating(){return m_floating;}
double Daily(){return m_daily;}
double Drawdown(){return m_drawdown;}
string Signal(){return m_signal;}

};

#endif