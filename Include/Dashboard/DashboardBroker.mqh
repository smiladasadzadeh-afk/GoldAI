#ifndef GOLD_DASHBOARD_BROKER_MQH
#define GOLD_DASHBOARD_BROKER_MQH

class CDashboardBroker
{

private:

//string m_name;

string m_server;

string m_company;

bool m_connected;

bool m_tradeAllowed;

bool m_marketOpen;

bool m_symbolSelected;

bool m_symbolTrade;

bool m_symbolVisible;

int m_digits;

double m_tickSize;

double m_tickValue;

double m_contractSize;

double m_minLot;

double m_maxLot;

double m_lotStep;

public:

CDashboardBroker()
{

Reset();

}

void Reset()
{

//m_name="";

m_server="";

m_company="";

m_connected=false;

m_tradeAllowed=false;

m_marketOpen=false;

m_symbolSelected=false;

m_symbolTrade=false;

m_symbolVisible=false;

m_digits=0;

m_tickSize=0;

m_tickValue=0;

m_contractSize=0;

m_minLot=0;

m_maxLot=0;

m_lotStep=0;

}

//void SetName(string value){m_name=value;}

void SetServer(string value){m_server=value;}

void SetCompany(string value){m_company=value;}

void SetConnected(bool value){m_connected=value;}

void SetTradeAllowed(bool value){m_tradeAllowed=value;}

void SetMarketOpen(bool value){m_marketOpen=value;}

void SetSymbolSelected(bool value){m_symbolSelected=value;}

void SetSymbolTrade(bool value){m_symbolTrade=value;}

void SetSymbolVisible(bool value){m_symbolVisible=value;}

void SetDigits(int value){m_digits=value;}

void SetTickSize(double value){m_tickSize=value;}

void SetTickValue(double value){m_tickValue=value;}

void SetContractSize(double value){m_contractSize=value;}

void SetMinLot(double value){m_minLot=value;}

void SetMaxLot(double value){m_maxLot=value;}

void SetLotStep(double value){m_lotStep=value;}

//string Name(){return m_name;}

string Server(){return m_server;}

string Company(){return m_company;}

bool Connected(){return m_connected;}

bool TradeAllowed(){return m_tradeAllowed;}

bool MarketOpen(){return m_marketOpen;}

bool SymbolSelected(){return m_symbolSelected;}

bool SymbolTrade(){return m_symbolTrade;}

bool SymbolVisible(){return m_symbolVisible;}

int Digits(){return m_digits;}

double TickSize(){return m_tickSize;}

double TickValue(){return m_tickValue;}

double ContractSize(){return m_contractSize;}

double MinLot(){return m_minLot;}

double MaxLot(){return m_maxLot;}

double LotStep(){return m_lotStep;}




};

#endif