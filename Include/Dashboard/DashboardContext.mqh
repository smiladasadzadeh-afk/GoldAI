#ifndef GOLD_DASHBOARD_CONTEXT_MQH
#define GOLD_DASHBOARD_CONTEXT_MQH

class CDashboardContext
{
public:

double Ping;
double AverageSpread;
double AverageSlippage;
double AverageExecution;

int Requotes;
int Rejects;
int PartialFills;
int TotalOrders;
int TotalDeals;

string SpreadState;
string PingState;
string ExecutionState;
string FillQuality;

int ExecutionHealth;

double   ConnectionQuality;

datetime LastTick;
datetime LastTrade;

bool     ServerAlive;
bool     TerminalOnline;
bool     VPSDetected;

string   VPSStatus;
string   VPSQuality;


   //=========================
   // AI
   //=========================

   int      Score;
   int      Confidence;


   string   Signal;
   string   Trend;
   string   Session;
   string   Structure;
   string   Reason;

   bool     TradeAllowed;

   //=========================
   // Account
   //=========================

   double   Balance;
   double   Equity;
   double   Margin;
   double   FreeMargin;
   double   Profit;
   double   Drawdown;
   
   
   double DailyProfit;

   //=========================
   // Market
   //=========================

   double   Bid;
   double   Ask;
   double   Spread;
   double   ATR;

   string   Volatility;
   string   KillZone;
   string   MarketState;

   //=========================
   // Trade
   //=========================

   int      Positions;
   int      BuyPositions;
   int      SellPositions;

   double   Lot;
   double   SL;
   double   TP;
   double FloatingProfit;
   double DailyLoss;


   //=========================
   // DNA
   //=========================

   int      DNAScore;
   string   DNAState;
   int    DNAConfidence;
   string DNAReason;

   //=========================
   // Memory
   //=========================

   int      BullBOSAge;
   int      BearBOSAge;

   int      BullCHoCHAge;
   int      BearCHoCHAge;

   int      BuySweepAge;
   int      SellSweepAge;

   int      BullFVGAge;
   int      BearFVGAge;

   int      BullOBAge;
   int      BearOBAge;

   int      Strength;
   int PatternCount;
   int FakeBreaks;
   //=========================
   // Statistics
   //=========================

   int      Trades;
   int      Wins;
   int      Losses;

   double   WinRate;
   double   ProfitFactor;
   double   NetProfit;

   double StatisticsDrawdown;

   //=========================
   // News
   //=========================
int    NewsScore;

string NewsState;
string NewsImpact;
string NewsCurrency;
string NewsEvent;

string NewsTime;
string NewsNextTime;

int    NewsCountdown;
int    NewsBeforeLock;
int    NewsAfterLock;

bool   NewsTradeAllowed;
bool   NewsFilterEnabled;


   bool     HighImpactNews;
   string   NewsText;
   
   string Company;
   string Server;

bool Connected;
bool TradeAllowedTerminal;
bool MarketOpen;

bool SymbolSelected;
bool SymbolVisible;
bool SymbolTrade;

int Digits;

double TickSize;
double TickValue;
double ContractSize;

double MinLot;
double MaxLot;
double LotStep;



bool SymbolReady;

int Slippage;

int Latency;
int FillSpeed;
int ExecutionTime;

public:

   void Reset()
   {
      Score=0;
      Confidence=0;

      Signal="WAIT";
      Trend="UNKNOWN";
      Session="UNKNOWN";
      Structure="-";
      Reason="-";

      TradeAllowed=false;

      Balance=0;
      Equity=0;
      Margin=0;
      FreeMargin=0;
      Profit=0;
      Drawdown=0;

      Bid=0;
      Ask=0;
      Spread=0;
      ATR=0;

      Volatility="NORMAL";
      KillZone="NONE";
      MarketState="IDLE";

      Positions=0;
      BuyPositions=0;
      SellPositions=0;

      Lot=0;
      SL=0;
      TP=0;

      DNAScore=0;
      DNAState="UNKNOWN";

      BullBOSAge=999;
      BearBOSAge=999;

      BullCHoCHAge=999;
      BearCHoCHAge=999;

      BuySweepAge=999;
      SellSweepAge=999;

      BullFVGAge=999;
      BearFVGAge=999;

      BullOBAge=999;
      BearOBAge=999;

      Strength=0;

      Trades=0;
      Wins=0;
      Losses=0;

      WinRate=0;
      ProfitFactor=0;
      NetProfit=0;
      
      PatternCount=0;
      FakeBreaks=0;

      HighImpactNews=false;
      NewsText="";
      


   }
};

#endif