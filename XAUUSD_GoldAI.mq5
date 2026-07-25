//+------------------------------------------------------------------+
//|                                                XAUUSD_GoldAI.mq5 |
//|                                  Copyright 2026, MetaQuotes Ltd. |
//|                                             https://www.mql5.com |
//+------------------------------------------------------------------+
#property copyright "Copyright 2026, MetaQuotes Ltd."
#property link      "https://www.mql5.com"
#property version   "1.00"

#include "Include/Market/BOSEngine.mqh"
#include "Include/Market/StructureEngine.mqh"
#include "Include/Market/SwingEngine.mqh"
#include "Include/Core/Brain.mqh"
#include "Include/Core/Session.mqh"
#include "Include/Core/Safety.mqh"
#include "Include/Risk/RiskManager.mqh"
#include "Include/Trade/Entry.mqh"
#include "Include/Trade/Manager.mqh"
#include "Include/Market/MarketEngine.mqh"
#include "Include/Market/CHoCHEngine.mqh"
#include "Include/Market/LiquidityEngine.mqh"
#include "Include/Market/FVGEngine.mqh"
#include "Include/Market/OrderBlockEngine.mqh"
#include "Include/Market/GoldDNAEngine.mqh"
#include "Include/Market/GoldSessionEngine.mqh"
#include "Include/Market/GoldVolatilityEngine.mqh"
#include "Include/Market/GoldATREngine.mqh"
#include "Include/Market/GoldKillZoneEngine.mqh"
#include "Include/Core/EntryEngine.mqh"
#include "Include/Market/TrendQualityEngine.mqh"
#include "Include/Market/LiquidityQualityEngine.mqh"
#include "Include/Market/OrderBlockQualityEngine.mqh"
#include "Include/Market/FVGQualityEngine.mqh"
#include "Include/Market/FVDLEngine.mqh"
#include "Include/Market/ManipulationEngine.mqh"
#include "Include/Market/ExpansionEngine.mqh"
#include "Include/Market/EqualLevelEngine.mqh"
#include "Include/Market/SequenceEngine.mqh"
#include "Include/Core/DynamicWeightEngine.mqh"
#include "Include/Risk/StopLossEngine.mqh"
#include "Include/Trade/TradeEngine.mqh"
#include "Include/Core/TradeGuard.mqh"
//#include "Include/Core/Dashboard.mqh"
#include "Include/Market/GoldMemoryEngine.mqh"

#include "Include/Core/TradeFilterEngine.mqh"
#include "Include/Core/ConfidenceEngine.mqh"
#include "Include/Core/MarketContext.mqh"
#include "Include/Core/MarketSnapshot.mqh"
#include "Include/Dashboard/DashboardMain.mqh"
//#include "DashboardData.mqh"

#include "Include/Dashboard/DashboardData.mqh"
#include "Include/Dashboard/NewsEngine.mqh"
#include "Include/Market/NewsCalendarProvider.mqh"




//+------------------------------------------------------------------+
//| Expert initialization function 

//+------------------------------------------------------------------+

//CDashboard Dashboard;
CSession Session;
CSafety Safety;
CTradeGuard Guard(30);
CRiskManager Risk;
CEntry Entry;
CManager Manager;
CMarketEngine Market;
CStopLossEngine SL(Market);
CSwingEngine Swing(Market,3,3);
CStructureEngine Structure(Swing);
CBOSEngine BOS(Market,Structure);
CCHoCHEngine CHoCH(Market,Structure);
CLiquidityEngine Liquidity(Market);
CFVGEngine FVG(Market);
COrderBlockEngine OB(Market);
CGoldDNAEngine GoldDNA;
CGoldSessionEngine SessionEngine;
CGoldVolatilityEngine Volatility(Market);
CGoldATREngine ATR;
CGoldKillZoneEngine KillZone;
CGoldMemoryEngine Memory;
CTradeFilterEngine Filter;
CConfidenceEngine Confidence;
CGoldDashboard Dashboard;
CDashboardData DashboardData;
CDashboardManager DashboardManager;
CTrendQualityEngine TrendQuality(
Structure,
BOS,
CHoCH
);

CLiquidityQualityEngine LiquidityQuality(
Liquidity
);

COrderBlockQualityEngine OrderBlockQuality(
OB
);

CFVGQualityEngine FVGQuality(
FVG
);

CFVDLEngine FVDL(
Market,
Liquidity,
FVG,
OB
);

CManipulationEngine Manipulation(
Market
);

CExpansionEngine Expansion(
Market
);

CNewsEngine News;

CEqualLevelEngine EqualLevel(
Market
);

CSequenceEngine Sequence(

BOS,

CHoCH,

Liquidity,

OB,

FVG

);

CDynamicWeightEngine Weight;

CGoldBrain Brain(
Structure,
BOS,
CHoCH,
Liquidity,
FVG,
OB,
GoldDNA,
Memory
);


CEntryEngine EntrySignalEngine(Brain);
CTradeEngine Trader(
EntrySignalEngine,
Risk,
SL
);


MarketContext Context;

MarketSnapshot Snapshot;


void UpdateContext()
{
   Context.Price = Market.Close(0);

   Context.Open = Market.Open(0);

   Context.High = Market.High(0);

   Context.Low = Market.Low(0);

   Context.Close = Market.Close(0);

   Context.Time = Market.Time(0);

   Context.ATR = ATR.Value();

   Context.BOSBull = BOS.Bullish();

   Context.BOSBear = BOS.Bearish();

   Context.CHoCHBull = CHoCH.Bullish();

   Context.CHoCHBear = CHoCH.Bearish();

   Context.BuySweep = Liquidity.BuySideSweep();

   Context.SellSweep = Liquidity.SellSideSweep();

   Context.FVGBull = FVG.BullishFVG();

   Context.FVGBear = FVG.BearishFVG();

   Context.OBBull = OB.BullishOB();

   Context.OBBear = OB.BearishOB();
}


void UpdateSnapshot()
{
   Snapshot.SessionScore      = SessionEngine.Score();

   Snapshot.VolatilityScore   = Volatility.Score();

   Snapshot.ATRScore = ATR.Score();

   Snapshot.KillZoneScore = KillZone.Score();

   Snapshot.TrendScore        = TrendQuality.Score();

   Snapshot.LiquidityScore    = LiquidityQuality.Score();

   Snapshot.OrderBlockScore   = OrderBlockQuality.Score();

   Snapshot.FVGScore          = FVGQuality.Score();

   Snapshot.FVDLScore         = FVDL.Score();

   Snapshot.ManipulationScore = Manipulation.Score();

   Snapshot.ExpansionScore    = Expansion.Score();

   Snapshot.NewsScore         = News.Score();

   Snapshot.EqualLevelScore   = EqualLevel.Score();

   Snapshot.SequenceScore     = Sequence.Score();

   Snapshot.ATR               = ATR.Value();
}





void UpdateDNA(
int sessionScore,
int volatilityScore,
int atrScore,
int killZoneScore,
int trendQualityScore,
int liquidityQualityScore,
int orderBlockQualityScore,
int fvgQualityScore,
int fvdlScore,
int manipulationScore,
int expansionScore,
int newsScore,
int equalLevelScore,
int sequenceScore,
double wTrend,
double wLiquidity,
double wOB,
double wFVG,
double wSequence
)
{

   GoldDNA.SetSessionScore(sessionScore);

   GoldDNA.SetVolatilityScore(volatilityScore);

   GoldDNA.SetATRScore(atrScore);

   GoldDNA.SetKillZoneScore(killZoneScore);

   GoldDNA.SetTrendQualityScore(
      (int)(trendQualityScore*wTrend)
   );

   GoldDNA.SetLiquidityQualityScore(
      (int)(liquidityQualityScore*wLiquidity)
   );

   GoldDNA.SetOrderBlockQualityScore(
      (int)(orderBlockQualityScore*wOB)
   );

   GoldDNA.SetFVGQualityScore(
      (int)(fvgQualityScore*wFVG)
   );

   GoldDNA.SetFVDLScore(
      fvdlScore
   );

   GoldDNA.SetManipulationScore(
      manipulationScore
   );

   GoldDNA.SetExpansionScore(
      expansionScore
   );

   GoldDNA.SetNewsScore(
      newsScore
   );

   GoldDNA.SetEqualLevelScore(
      equalLevelScore
   );

   GoldDNA.SetSequenceScore(
      (int)(sequenceScore*wSequence)
   );

   GoldDNA.Update();
   
   //++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
DashboardData.DNA.SetSession(sessionScore);

DashboardData.DNA.SetVolatility(volatilityScore);

DashboardData.DNA.SetATR(atrScore);

DashboardData.DNA.SetKillZone(killZoneScore);

DashboardData.DNA.SetTrend(trendQualityScore);

DashboardData.DNA.SetLiquidity(liquidityQualityScore);

DashboardData.DNA.SetOB(orderBlockQualityScore);

DashboardData.DNA.SetFVG(fvgQualityScore);

DashboardData.DNA.SetSequence(sequenceScore);

DashboardData.DNA.SetNews(newsScore);

DashboardData.DNA.SetTotal(
GoldDNA.Score()
);
//+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
DashboardData.DNA.SetScore(
GoldDNA.Score()
);

DashboardData.DNA.SetConfidence(
GoldDNA.Confidence()
);

DashboardData.DNA.SetState(
GoldDNA.StateName()
);

DashboardData.DNA.SetReason(
GoldDNA.Reason()
);


}

void UpdateMemory()
{
   //====================================================
   // SAVE EVENTS
   //====================================================

   if(Context.BOSBull)
      Memory.SaveBullBOS(Context.Price);

   if(Context.BOSBear)
      Memory.SaveBearBOS(Context.Price);

   if(Context.CHoCHBull)
      Memory.SaveBullCHoCH(Context.Price);

   if(Context.CHoCHBear)
      Memory.SaveBearCHoCH(Context.Price);

   if(Context.BuySweep)
      Memory.SaveBuySweep(Context.Price);

   if(Context.SellSweep)
      Memory.SaveSellSweep(Context.Price);

   if(Context.OBBull)
      Memory.SaveBullOB(Context.Price);

   if(Context.OBBear)
      Memory.SaveBearOB(Context.Price);

   if(Context.FVGBull)
      Memory.SaveBullFVG(Context.Price);

   if(Context.FVGBear)
      Memory.SaveBearFVG(Context.Price);

   //====================================================
   // UPDATE MEMORY
   //====================================================

   Memory.Update();

   //====================================================
   // DASHBOARD DATA
   //====================================================

   DashboardData.SetBullBOSAge(Memory.BullBOSAge());
   DashboardData.SetBearBOSAge(Memory.BearBOSAge());

   DashboardData.SetBullCHoCHAge(Memory.BullCHoCHAge());
   DashboardData.SetBearCHoCHAge(Memory.BearCHoCHAge());

   DashboardData.SetBuySweepAge(Memory.BuySweepAge());
   DashboardData.SetSellSweepAge(Memory.SellSweepAge());

   DashboardData.SetBullOBAge(Memory.BullOBAge());
   DashboardData.SetBearOBAge(Memory.BearOBAge());

   DashboardData.SetBullFVGAge(Memory.BullFVGAge());
   DashboardData.SetBearFVGAge(Memory.BearFVGAge());

   DashboardData.SetPatternCount(Memory.PatternCount());

   DashboardData.SetFakeBreaks(Memory.FakeBreaks());

   DashboardData.SetStrength(Memory.Strength());

   DashboardData.SetQuality(Memory.Quality());

   DashboardData.SetReady(Memory.Ready());
}





void UpdateDashboard(
double price,
int score,
int confidence,
int sessionScore,
int volatilityScore,
int atrScore,
int killZoneScore,
int trendQualityScore,
int liquidityQualityScore,
int orderBlockQualityScore,
int fvgQualityScore,
int fvdlScore,
int manipulationScore,
int expansionScore,
int equalLevelScore,
int sequenceScore,
int newsScore,
double atrValue,
string sessionText,
string killZoneName,
string trendQuality,
string liquidityQuality,
string orderBlockQuality,
string fvgQuality,
string fvdlState,
string manipulationState,
string expansionState,
string equalLevelState,
string sequenceState,
string newsState,
string trendText,
string decisionText,
double lot,
double slBuy,
double tpBuy
)
{

double spread =
(SymbolInfoDouble(_Symbol,SYMBOL_ASK)-
 SymbolInfoDouble(_Symbol,SYMBOL_BID))/_Point;

int buyProbability=MathMax(0,score);
int sellProbability=100-buyProbability;

int positions=PositionsTotal();

double floating=AccountInfoDouble(ACCOUNT_PROFIT);

double daily=AccountInfoDouble(ACCOUNT_EQUITY)
            -AccountInfoDouble(ACCOUNT_BALANCE);

double winRate=0;
double profitFactor=0;
double drawdown=0;

DashboardData.AI.SetScore(score);

DashboardData.AI.SetConfidence(confidence);

DashboardData.AI.SetSignal(decisionText);

DashboardData.AI.SetTrend(trendText);

DashboardData.AI.SetSession(sessionText);

DashboardData.AI.SetState(
decisionText=="WAIT"
?
"SCANNING"
:
"READY"
);

DashboardData.AI.SetStructure(

Context.BOSBull
?
"BULL BOS"
:

Context.BOSBear
?
"BEAR BOS"
:
"NONE"

);

DashboardData.AI.SetReason(

decisionText=="BUY"

?

"BUY CONDITIONS CONFIRMED"

:

decisionText=="SELL"

?

"SELL CONDITIONS CONFIRMED"

:

"WAIT FOR SETUP"

);

DashboardData.Confidence.SetConfidence(confidence);

DashboardData.Confidence.SetScore(score);

DashboardData.Confidence.SetSignalStrength(score);

DashboardData.Confidence.SetEntryQuality(orderBlockQualityScore);

DashboardData.Confidence.SetMarketQuality(trendQualityScore);

DashboardData.Confidence.SetTradeQuality(liquidityQualityScore);

DashboardData.Confidence.SetTradeAllowed(true);

DashboardData.Confidence.UpdateLevel();



DashboardData.Confidence.UpdateLevel();

DashboardData.Account.SetBalance(
   AccountInfoDouble(ACCOUNT_BALANCE)
);

DashboardData.Account.SetEquity(
   AccountInfoDouble(ACCOUNT_EQUITY)
);

DashboardData.Account.SetFreeMargin(
   AccountInfoDouble(ACCOUNT_MARGIN_FREE)
);

DashboardData.Account.SetMargin(
   AccountInfoDouble(ACCOUNT_MARGIN)
);

DashboardData.Account.SetProfit(
   AccountInfoDouble(ACCOUNT_PROFIT)
);

DashboardData.Account.SetFloating(floating);


DashboardData.Account.SetDrawdown(
   drawdown
);

DashboardData.Market.SetPrice(price);

DashboardData.Market.SetSpread(spread);

DashboardData.Market.SetATR(atrValue);

DashboardData.Market.SetSession(sessionText);

DashboardData.Market.SetKillZone(killZoneName);

DashboardData.Market.SetTrend(trendText);

DashboardData.Market.SetState(decisionText);


DashboardData.Trade.SetSignal(decisionText);

DashboardData.Trade.SetPositions(PositionsTotal());

DashboardData.Trade.SetLot(lot);

DashboardData.Trade.SetSL(slBuy);

DashboardData.Trade.SetTP(tpBuy);

DashboardData.Trade.SetFloating(AccountInfoDouble(ACCOUNT_PROFIT));

DashboardData.Trade.SetDaily(
AccountInfoDouble(ACCOUNT_EQUITY)
-
AccountInfoDouble(ACCOUNT_BALANCE)
);

DashboardData.Trade.SetDrawdown(0.0);




//========================
// MEMORY -> DASHBOARD
//========================

DashboardData.Memory.SetBullBOSAge(
Memory.BullBOSAge());

DashboardData.Memory.SetBearBOSAge(
Memory.BearBOSAge());

DashboardData.Memory.SetBullCHoCHAge(
Memory.BullCHoCHAge());

DashboardData.Memory.SetBearCHoCHAge(
Memory.BearCHoCHAge());

DashboardData.Memory.SetBuySweepAge(
Memory.BuySweepAge());

DashboardData.Memory.SetBullBOSAge(Memory.BullBOSAge());

DashboardData.Memory.SetBearBOSAge(Memory.BearBOSAge());

DashboardData.Memory.SetBullCHoCHAge(Memory.BullCHoCHAge());

DashboardData.Memory.SetBearCHoCHAge(Memory.BearCHoCHAge());

DashboardData.Memory.SetBuySweepAge(Memory.BuySweepAge());

DashboardData.Memory.SetSellSweepAge(Memory.SellSweepAge());

DashboardData.Memory.SetBullOBAge(Memory.BullOBAge());

DashboardData.Memory.SetBearOBAge(Memory.BearOBAge());

DashboardData.Memory.SetBullFVGAge(Memory.BullFVGAge());

DashboardData.Memory.SetBearFVGAge(Memory.BearFVGAge());

DashboardData.Memory.SetPatternCount(Memory.PatternCount());

DashboardData.Memory.SetFakeBreaks(Memory.FakeBreaks());

DashboardData.Memory.SetStrength(Memory.Strength());

DashboardData.Memory.SetQuality(Memory.Quality());

DashboardData.Memory.SetReady(Memory.Ready());




DashboardData.Statistics.SetTrades(PositionsTotal());

DashboardData.Statistics.SetWins(0);

DashboardData.Statistics.SetLosses(0);

DashboardData.Statistics.SetWinRate(0);

DashboardData.Statistics.SetProfitFactor(0);

DashboardData.Statistics.SetNetProfit(
   AccountInfoDouble(ACCOUNT_PROFIT)
);

DashboardData.Statistics.SetDrawdown(0);



Dashboard.Update(

_Symbol,

price,

spread,

atrValue,

atrScore,

score,

confidence,

sessionText,

killZoneName,

trendText,

decisionText,

buyProbability,

sellProbability,

positions,

floating,

daily,

winRate,

profitFactor,

drawdown,

lot,

slBuy,

tpBuy,

Context.BOSBull,

Context.CHoCHBull,

Context.BuySweep,

Context.OBBull,

Context.FVGBull,

fvdlScore>0,

manipulationScore>0,

expansionScore>0,

equalLevelScore>0,

sequenceScore>0,

newsScore>50

);

}



int OnInit()
{




   Comment("INIT OK v2");

   EventSetTimer(60);
   
   Dashboard.Create();
   Print("Dashboard Created");
   
   return(INIT_SUCCEEDED);
}


void OnDeinit(const int reason)
  {
   ObjectsDeleteAll(0,"GAI_");

  }

//+------------------------------------------------------------------+

void OnTick()
{

UpdateContext();

News.Update();

UpdateSnapshot();


double price =
Context.Price;

double slBuy =
SL.BuySL();


double slSell =
SL.SellSL();


double tpBuy =
SL.BuyTP(price,slBuy);


double tpSell =
SL.SellTP(price,slSell);

bool high = Swing.IsSwingHigh(3);
bool low  = Swing.IsSwingLow(3);
MarketTrend trend =
Structure.Analyze();
string trendText;

string sessionText =
SessionEngine.Name();

int sessionScore =
Snapshot.SessionScore;

int volatilityScore =
Snapshot.VolatilityScore;

double atrValue =
Snapshot.ATR;

int atrScore =
Snapshot.ATRScore;


int killZoneScore =
Snapshot.KillZoneScore;

string killZoneName=
KillZone.Name();
int trendQualityScore =
Snapshot.TrendScore;

string trendQuality =
TrendQuality.Quality();

int liquidityQualityScore =
Snapshot.LiquidityScore;

string liquidityQuality =
LiquidityQuality.Quality();

int orderBlockQualityScore =
Snapshot.OrderBlockScore;

string orderBlockQuality =
OrderBlockQuality.Quality();

int fvgQualityScore =
Snapshot.FVGScore;

string fvgQuality =
FVGQuality.Quality();

int fvdlScore =
Snapshot.FVDLScore;

string fvdlState =
FVDL.State();

int manipulationScore =
Snapshot.ManipulationScore;

string manipulationState =
Manipulation.State();

int expansionScore =
Snapshot.ExpansionScore;

string expansionState =
Expansion.State();

int newsScore =
Snapshot.NewsScore;

string newsState =
News.State();

int equalLevelScore =
Snapshot.EqualLevelScore;

string equalLevelState =
EqualLevel.State();

int sequenceScore =
Snapshot.SequenceScore;

string sequenceState =
Sequence.State();


double wTrend=
Weight.TrendWeight(
trendQualityScore
);

double wLiquidity=
Weight.LiquidityWeight(
liquidityQualityScore
);

double wOB=
Weight.OrderBlockWeight(
orderBlockQualityScore
);

double wFVG=
Weight.FVGWeight(
fvgQualityScore
);

double wSequence=
Weight.SequenceWeight(
sequenceScore
);

double spread =
(SymbolInfoDouble(_Symbol,SYMBOL_ASK)-
 SymbolInfoDouble(_Symbol,SYMBOL_BID))/_Point;

if(trend==TREND_BULLISH)
trendText="BULLISH";

else if(trend==TREND_BEARISH)
trendText="BEARISH";

else if(trend==TREND_RANGE)
trendText="RANGE";

else
trendText="UNKNOWN";
//************************************************
UpdateMemory();

//*****************************************************************

UpdateDNA(

sessionScore,

volatilityScore,

atrScore,

killZoneScore,

trendQualityScore,

liquidityQualityScore,

orderBlockQualityScore,

fvgQualityScore,

fvdlScore,

manipulationScore,

expansionScore,

newsScore,

equalLevelScore,

sequenceScore,

wTrend,

wLiquidity,

wOB,

wFVG,

wSequence

);


TradeDecision decision =
Brain.Decide();

Print("Score = ", Brain.Score());
Print("Decision = ", decision);



EntrySignal entry =
EntrySignalEngine.Check();

string decisionText;


if(decision==DECISION_BUY)
decisionText="BUY";

else if(decision==DECISION_SELL)
decisionText="SELL";

else
decisionText="WAIT";

string entryText;


if(entry==ENTRY_BUY)
entryText="BUY";


else if(entry==ENTRY_SELL)
entryText="SELL";


else
entryText="NONE";




Manager.Manage();


Snapshot.TotalScore = Brain.Score();

Snapshot.Confidence =
Confidence.Calculate(Snapshot.TotalScore);

int score =
Snapshot.TotalScore;

int confidence =
Snapshot.Confidence;


Print("Confidence = ", confidence);

bool allowTrade =
Filter.AllowTrade(
score,
trendQualityScore,
liquidityQualityScore,
orderBlockQualityScore,
fvgQualityScore,
newsScore
);

if(false && !allowTrade)
   return;

double lot =
Risk.GetLot(0.25);




if(Guard.Allowed())
{

Trader.Execute();

Guard.MarkTrade();

}


DashboardManager.Update();

UpdateDashboard(

price,

score,

confidence,

sessionScore,

volatilityScore,

atrScore,

killZoneScore,

trendQualityScore,

liquidityQualityScore,

orderBlockQualityScore,

fvgQualityScore,

fvdlScore,

manipulationScore,

expansionScore,

equalLevelScore,

sequenceScore,

newsScore,

atrValue,

sessionText,

killZoneName,

trendQuality,

liquidityQuality,

orderBlockQuality,

fvgQuality,

fvdlState,

manipulationState,

expansionState,

equalLevelState,

sequenceState,

newsState,

trendText,
decisionText,
lot,
slBuy,
tpBuy

);

}
//+------------------------------------------------------------------+
//| Timer function                                                   |
//+------------------------------------------------------------------+
void OnTimer()
  {
//---
   
  }
//+------------------------------------------------------------------+
//| Trade function                                                   |
//+------------------------------------------------------------------+
void OnTrade()
  {
//---
   
  }
//+------------------------------------------------------------------+
//| TradeTransaction function                                        |
//+------------------------------------------------------------------+
void OnTradeTransaction(const MqlTradeTransaction& trans,
                        const MqlTradeRequest& request,
                        const MqlTradeResult& result)
  {
//---
   
  }
//+------------------------------------------------------------------+
//| Tester function                                                  |
//+------------------------------------------------------------------+
double OnTester()
  {
//---
   double ret=0.0;
//---

//---
   return(ret);
  }
//+------------------------------------------------------------------+
//| TesterInit function                                              |
//+------------------------------------------------------------------+
void OnTesterInit()
  {
//---
   
  }
//+------------------------------------------------------------------+
//| TesterPass function                                              |
//+------------------------------------------------------------------+
void OnTesterPass()
  {
//---
   
  }
//+------------------------------------------------------------------+
//| TesterDeinit function                                            |
//+------------------------------------------------------------------+
void OnTesterDeinit()
  {
//---
   
  }
//+------------------------------------------------------------------+
//| ChartEvent function                                              |
//+------------------------------------------------------------------+
void OnChartEvent(const int32_t id,
                  const long &lparam,
                  const double &dparam,
                  const string &sparam)
  {
//---
   
  }
//+------------------------------------------------------------------+
//| BookEvent function                                               |
//+------------------------------------------------------------------+
void OnBookEvent(const string &symbol)
  {
//---
   
  }
//+------------------------------------------------------------------+
