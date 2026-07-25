#ifndef GOLD_DASHBOARD_STATISTICS_MQH
#define GOLD_DASHBOARD_STATISTICS_MQH

class CDashboardStatistics
{
private:

int    mTrades;
int    mWins;
int    mLosses;

double mWinRate;
double mProfitFactor;

double mNetProfit;
double mDrawdown;

public:

CDashboardStatistics()
{
   Reset();
}

void Reset()
{
   mTrades=0;
   mWins=0;
   mLosses=0;

   mWinRate=0;
   mProfitFactor=0;

   mNetProfit=0;
   mDrawdown=0;
}

void SetTrades(int v){mTrades=v;}
void SetWins(int v){mWins=v;}
void SetLosses(int v){mLosses=v;}

void SetWinRate(double v){mWinRate=v;}
void SetProfitFactor(double v){mProfitFactor=v;}

void SetNetProfit(double v){mNetProfit=v;}
void SetDrawdown(double v){mDrawdown=v;}

int Trades(){return mTrades;}
int Wins(){return mWins;}
int Losses(){return mLosses;}

double WinRate(){return mWinRate;}
double ProfitFactor(){return mProfitFactor;}

double NetProfit(){return mNetProfit;}
double Drawdown(){return mDrawdown;}

};

#endif