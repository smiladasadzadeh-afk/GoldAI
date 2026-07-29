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
#include "Include/Market/GoldMemoryEngine.mqh"
#include "Include/Core/TradeFilterEngine.mqh"
#include "Include/Core/ConfidenceEngine.mqh"
#include "Include/Core/MarketContext.mqh"
#include "Include/Core/MarketSnapshot.mqh"
#include "Include/Dashboard/DashboardData.mqh"
#include "Include/Dashboard/DashboardManager.mqh"
#include "Include/Dashboard/NewsEngine.mqh"
#include "Include/Market/NewsCalendarProvider.mqh"
#include "Include/Core/StatisticsEngine.mqh"
#include "Include/Dashboard/DashboardContextBuilder.mqh"

CDashboardContextBuilder ContextBuilder;
CDashboardContext DashboardContext;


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
CDashboardData DashboardData;
CDashboardManager DashboardManager;
//CDashboardRenderer Dashboard;
CStatisticsEngine Statistics;
CTrendQualityEngine TrendQuality(Structure,BOS,CHoCH);
CLiquidityQualityEngine LiquidityQuality(Liquidity);
COrderBlockQualityEngine OrderBlockQuality(OB);
CFVGQualityEngine FVGQuality(FVG);
CFVDLEngine FVDL(Market,Liquidity,FVG,OB);
CManipulationEngine Manipulation(Market);
CExpansionEngine Expansion(Market);
CNewsEngine News;
CEqualLevelEngine EqualLevel(Market);
CSequenceEngine Sequence(BOS,CHoCH,Liquidity,OB,FVG);
CDynamicWeightEngine Weight;
CGoldBrain Brain(Structure,BOS,CHoCH,Liquidity,FVG,OB,GoldDNA,Memory);
CEntryEngine EntrySignalEngine(Brain);
CTradeEngine Trader(EntrySignalEngine,Risk,SL);
MarketContext Context;
MarketSnapshot Snapshot;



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

}


int OnInit()
{
   Comment("");

   DashboardManager.Create();

   DashboardManager.SetStatisticsEngine(Statistics);
   ContextBuilder.SetStatisticsEngine(Statistics);

   EventSetTimer(60);

   Print("Dashboard Created");

   return(INIT_SUCCEEDED);
}

//+---------------------------------------------------------------------------------------------------------------------------------------------------------------+

void OnTick()
{

   News.Update();


   ContextBuilder.Build(DashboardContext);


   DashboardManager.SetContext(
      DashboardContext
   );


   DashboardManager.Update();


   EntrySignal entry =
   EntrySignalEngine.Check();


   Manager.Manage();


   if(Guard.Allowed())
   {
      Trader.Execute();

      Guard.MarkTrade();
   }


   Statistics.Update();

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
