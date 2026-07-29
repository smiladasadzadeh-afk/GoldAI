#ifndef GOLD_DASHBOARD_MARKET_MQH
#define GOLD_DASHBOARD_MARKET_MQH

class CDashboardMarket
{

private:

double m_price;
double m_spread;
double m_atr;
string m_symbol;

double m_bid;
double m_ask;

string m_volatility;

string m_session;
string m_killZone;
string m_trend;
string m_state;

public:

CDashboardMarket()
{
   Reset();
}

void Reset()
{
m_symbol="";

m_bid=0;
m_ask=0;

m_volatility="NORMAL";

   m_price=0;
   m_spread=0;
   m_atr=0;

   m_session="NONE";
   m_killZone="NONE";
   m_trend="UNKNOWN";
   m_state="IDLE";
}

void SetPrice(double v){m_price=v;}
void SetSpread(double v){m_spread=v;}
void SetATR(double v){m_atr=v;}
void SetSymbol(string v){m_symbol=v;}

void SetBid(double v){m_bid=v;}
void SetAsk(double v){m_ask=v;}

void SetVolatility(string v){m_volatility=v;}

void SetSession(string v){m_session=v;}
void SetKillZone(string v){m_killZone=v;}
void SetTrend(string v){m_trend=v;}
void SetState(string v){m_state=v;}

double Price(){return m_price;}
double Spread(){return m_spread;}
double ATR(){return m_atr;}
string Symbol(){return m_symbol;}

double Bid(){return m_bid;}
double Ask(){return m_ask;}

string Volatility(){return m_volatility;}

string Session(){return m_session;}
string KillZone(){return m_killZone;}
string Trend(){return m_trend;}
string State(){return m_state;}

};

#endif