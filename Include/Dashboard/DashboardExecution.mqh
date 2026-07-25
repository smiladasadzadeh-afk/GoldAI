#ifndef GOLD_DASHBOARD_EXECUTION_MQH
#define GOLD_DASHBOARD_EXECUTION_MQH

class CDashboardExecution
{

private:

double m_spread;

double m_slippage;

double m_latency;

double m_fillSpeed;

double m_executionTime;

double m_ping;

double m_averageSpread;

double m_averageSlippage;

double m_averageExecution;

int m_requotes;

int m_rejects;

int m_partialFills;

int m_totalOrders;

int m_totalDeals;



bool m_tradeAllowed;

bool m_marketOpen;

bool m_symbolReady;

bool m_serverConnected;

string m_spreadState;

string m_pingState;

string m_executionState;

string m_fillQuality;

int m_health;

bool m_realtime;

bool m_tradeBusy;

bool m_orderSending;

bool m_waitingFill;


public:

CDashboardExecution()
{

Reset();

}

void Reset()
{

m_spread=0;

m_slippage=0;

m_latency=0;

m_fillSpeed=0;

m_executionTime=0;

m_health=0;

m_tradeAllowed=false;

m_marketOpen=false;

m_symbolReady=false;

m_serverConnected=false;

m_spreadState="UNKNOWN";

m_pingState="UNKNOWN";

m_executionState="UNKNOWN";

m_fillQuality="UNKNOWN";



m_ping=0;

m_averageSpread=0;

m_averageSlippage=0;

m_averageExecution=0;

m_requotes=0;

m_rejects=0;

m_partialFills=0;

m_totalOrders=0;

m_totalDeals=0;





}

void SetSpread(double value){m_spread=value;}

void SetSlippage(double value){m_slippage=value;}

void SetLatency(double value){m_latency=value;}

void SetFillSpeed(double value){m_fillSpeed=value;}

void SetExecutionTime(double value){m_executionTime=value;}


void SetPing(double value)
{
m_ping=value;
}

void SetAverageSpread(double value)
{
m_averageSpread=value;
}

void SetAverageSlippage(double value)
{
m_averageSlippage=value;
}

void SetAverageExecution(double value)
{
m_averageExecution=value;
}

void SetRequotes(int value)
{
m_requotes=value;
}

void SetRejects(int value)
{
m_rejects=value;
}

void SetPartialFills(int value)
{
m_partialFills=value;
}

void SetTotalOrders(int value)
{
m_totalOrders=value;
}

void SetTotalDeals(int value)
{
m_totalDeals=value;
}




void SetTradeAllowed(bool value){m_tradeAllowed=value;}

void SetMarketOpen(bool value){m_marketOpen=value;}

void SetSymbolReady(bool value){m_symbolReady=value;}

void SetServerConnected(bool value){m_serverConnected=value;}

void SetSpreadState(string value){m_spreadState=value;}

void SetPingState(string value)
{
m_pingState=value;
}

void SetExecutionState(string value){m_executionState=value;}

void SetFillQuality(string value){m_fillQuality=value;}

void SetHealth(int value)
{
m_health=value;
}

double Spread(){return m_spread;}

double Slippage(){return m_slippage;}

double Latency(){return m_latency;}

double FillSpeed(){return m_fillSpeed;}

double ExecutionTime(){return m_executionTime;}

double Ping()
{
return m_ping;
}

double AverageSpread()
{
return m_averageSpread;
}

double AverageSlippage()
{
return m_averageSlippage;
}

double AverageExecution()
{
return m_averageExecution;
}

int Requotes()
{
return m_requotes;
}

int Rejects()
{
return m_rejects;
}

int PartialFills()
{
return m_partialFills;
}

int TotalOrders()
{
return m_totalOrders;
}

int TotalDeals()
{
return m_totalDeals;
}

int Health()
{
return m_health;
}

bool TradeAllowed(){return m_tradeAllowed;}

bool MarketOpen(){return m_marketOpen;}

bool SymbolReady(){return m_symbolReady;}

bool ServerConnected(){return m_serverConnected;}

string SpreadState(){return m_spreadState;}

string PingState()
{
return m_pingState;
}

string ExecutionState(){return m_executionState;}

string FillQuality(){return m_fillQuality;}

};

#endif