#ifndef GOLD_DASHBOARD_MANAGER_MQH
#define GOLD_DASHBOARD_MANAGER_MQH

#include "DashboardData.mqh"
#include "DashboardAccountUI.mqh"
#include "DashboardBrokerUI.mqh"
#include "DashboardExecutionUI.mqh"
#include "DashboardNewsUI.mqh"
#include "NewsEngine.mqh"

extern CDashboardData DashboardData;

class CDashboardManager
{

public:

void Update()
{
Print("DashboardManager Update");

UpdateAuto();

UpdateAI();

UpdateAccount();

UpdateExecution();

ExecutionUI.Update();

UpdateBroker();

UpdateVPS();

UpdateConfidence();

AccountUI.Update();

BrokerUI.Update();

UpdateNews();

ChartRedraw();

NewsUI.Update();

}

private:

CDashboardAccountUI AccountUI;

CDashboardBrokerUI BrokerUI;

CDashboardExecutionUI ExecutionUI;

CNewsEngine      NewsEngine;

CDashboardNewsUI NewsUI;

void UpdateAuto()
{

bool trading=
TerminalInfoInteger(TERMINAL_TRADE_ALLOWED);

DashboardData.Auto.SetTrading(trading);

DashboardData.Auto.SetPermission(trading);

DashboardData.Auto.SetSession(true);

DashboardData.Auto.SetFilters(true);

DashboardData.Auto.SetNews(true);

//----------------------------

if(!trading)
{

DashboardData.Auto.SetStatus("BLOCKED");

}

else
{

DashboardData.Auto.SetStatus("SCANNING");

}

}

void UpdateAI()
{
}

void UpdateAccount()
{
   //==========================
   // ACCOUNT
   //==========================

   double balance     = AccountInfoDouble(ACCOUNT_BALANCE);

   double equity      = AccountInfoDouble(ACCOUNT_EQUITY);

   double margin      = AccountInfoDouble(ACCOUNT_MARGIN);

   double freeMargin  = AccountInfoDouble(ACCOUNT_MARGIN_FREE);

   double marginLevel = AccountInfoDouble(ACCOUNT_MARGIN_LEVEL);

   double profit      = AccountInfoDouble(ACCOUNT_PROFIT);

   DashboardData.Account.SetBalance(balance);

   DashboardData.Account.SetEquity(equity);

   DashboardData.Account.SetMargin(margin);

   DashboardData.Account.SetFreeMargin(freeMargin);

   DashboardData.Account.SetMarginLevel(marginLevel);

   DashboardData.Account.SetProfit(profit);

   DashboardData.Account.SetFloating(profit);

   //==========================
   // DRAWDOWN
   //==========================

   double dd = 0.0;

   if(balance > 0.0)
      dd = ((balance - equity) / balance) * 100.0;

   if(dd < 0.0)
      dd = 0.0;

   DashboardData.Account.SetDrawdown(dd);

   //==========================
   // HEALTH
   //==========================

   if(dd < 5.0)
   {
      DashboardData.Account.SetHealth("EXCELLENT");
      DashboardData.Account.SetSafe(true);
   }
   else
   if(dd < 10.0)
   {
      DashboardData.Account.SetHealth("GOOD");
      DashboardData.Account.SetSafe(true);
   }
   else
   if(dd < 20.0)
   {
      DashboardData.Account.SetHealth("WARNING");
      DashboardData.Account.SetSafe(false);
   }
   else
   {
      DashboardData.Account.SetHealth("DANGER");
      DashboardData.Account.SetSafe(false);
   }

   //==========================
   // RISK
   //==========================

   DashboardData.Account.SetRisk(dd);

   //==========================
   // EXPOSURE
   //==========================

   double exposure = 0.0;

   if(equity > 0.0)
      exposure = (margin / equity) * 100.0;

   DashboardData.Account.SetExposure(exposure);
}



void UpdateExecution()
{

double spread=
(SymbolInfoDouble(_Symbol,SYMBOL_ASK)
-
SymbolInfoDouble(_Symbol,SYMBOL_BID))
/
_Point;

DashboardData.Execution.SetSpread(spread);

//------------------------------------------------
// Spread State
//------------------------------------------------

if(spread<=8)
   DashboardData.Execution.SetSpreadState("EXTREME");

else
if(spread<=12)
   DashboardData.Execution.SetSpreadState("HIGH");

else
if(spread<=18)
   DashboardData.Execution.SetSpreadState("GOOD");

else
if(spread<=25)
   DashboardData.Execution.SetSpreadState("NORMAL");

else
if(spread<=35)
   DashboardData.Execution.SetSpreadState("LOW");

else
if(spread<=50)
   DashboardData.Execution.SetSpreadState("VERY LOW");

else
   DashboardData.Execution.SetSpreadState("DEAD");

//------------------------------------------------

bool connected=
TerminalInfoInteger(TERMINAL_CONNECTED);

bool tradeAllowed=
TerminalInfoInteger(TERMINAL_TRADE_ALLOWED);

bool symbolReady=
SymbolInfoInteger(_Symbol,SYMBOL_SELECT);

bool marketOpen=
(SymbolInfoInteger(_Symbol,SYMBOL_TRADE_MODE)!=SYMBOL_TRADE_MODE_DISABLED);

//------------------------------------------------

DashboardData.Execution.SetTradeAllowed(tradeAllowed);

DashboardData.Execution.SetMarketOpen(marketOpen);

DashboardData.Execution.SetSymbolReady(symbolReady);

DashboardData.Execution.SetServerConnected(connected);

//------------------------------------------------
// وضعیت کلی Execution
//------------------------------------------------

if(!connected)
{

DashboardData.Execution.SetExecutionState("OFFLINE");

}

else
if(!tradeAllowed)
{

DashboardData.Execution.SetExecutionState("BLOCKED");

}

else
if(!marketOpen)
{

DashboardData.Execution.SetExecutionState("MARKET CLOSED");

}

else
if(!symbolReady)
{

DashboardData.Execution.SetExecutionState("SYMBOL ERROR");

}

else
{

DashboardData.Execution.SetExecutionState("READY");

}

//------------------------------------------------
// Live Metrics
//------------------------------------------------

DashboardData.Execution.SetSlippage(SymbolInfoInteger(_Symbol,SYMBOL_SPREAD));

DashboardData.Execution.SetLatency(-1);

DashboardData.Execution.SetFillSpeed(-1);

DashboardData.Execution.SetExecutionTime(-1);

//------------------------------------------------
// Fill Quality
//------------------------------------------------

if(!connected)
{

DashboardData.Execution.SetFillQuality("OFFLINE");

}

else
if(!tradeAllowed)
{

DashboardData.Execution.SetFillQuality("BLOCKED");

}

else
{

DashboardData.Execution.SetFillQuality("READY");

}

}



void UpdateBroker()
{

DashboardData.Broker.SetCompany(
AccountInfoString(ACCOUNT_COMPANY));

DashboardData.Broker.SetServer(
AccountInfoString(ACCOUNT_SERVER));

DashboardData.Broker.SetConnected(
TerminalInfoInteger(TERMINAL_CONNECTED));

DashboardData.Broker.SetTradeAllowed(
TerminalInfoInteger(TERMINAL_TRADE_ALLOWED));

DashboardData.Broker.SetMarketOpen(
!TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) ? false : true);

DashboardData.Broker.SetSymbolSelected(
SymbolSelect(_Symbol,true));

DashboardData.Broker.SetSymbolVisible(
SymbolInfoInteger(_Symbol,SYMBOL_VISIBLE));

DashboardData.Broker.SetSymbolTrade(
SymbolInfoInteger(_Symbol,SYMBOL_TRADE_MODE)!=SYMBOL_TRADE_MODE_DISABLED);

DashboardData.Broker.SetDigits(
(int)SymbolInfoInteger(_Symbol,SYMBOL_DIGITS));

DashboardData.Broker.SetTickSize(
SymbolInfoDouble(_Symbol,SYMBOL_TRADE_TICK_SIZE));

DashboardData.Broker.SetTickValue(
SymbolInfoDouble(_Symbol,SYMBOL_TRADE_TICK_VALUE));

DashboardData.Broker.SetContractSize(
SymbolInfoDouble(_Symbol,SYMBOL_TRADE_CONTRACT_SIZE));

DashboardData.Broker.SetMinLot(
SymbolInfoDouble(_Symbol,SYMBOL_VOLUME_MIN));

DashboardData.Broker.SetMaxLot(
SymbolInfoDouble(_Symbol,SYMBOL_VOLUME_MAX));

DashboardData.Broker.SetLotStep(
SymbolInfoDouble(_Symbol,SYMBOL_VOLUME_STEP));

}

void UpdateVPS()
{
   bool connected =
      (bool)TerminalInfoInteger(TERMINAL_CONNECTED);

   bool vps =
      (bool)TerminalInfoInteger(TERMINAL_VPS);

   datetime lastTick = TimeCurrent();

   int secondsFromTick =
      (int)(TimeCurrent() - lastTick);

   bool serverAlive =
      (secondsFromTick < 120);

   DashboardData.VPS.SetConnected(connected);

   DashboardData.VPS.SetServerAlive(serverAlive);

   DashboardData.VPS.SetTerminalOnline(
      MQLInfoInteger(MQL_PROGRAM_TYPE)==PROGRAM_EXPERT
   );

   DashboardData.VPS.SetVPSDetected(vps);

   DashboardData.VPS.SetLastTick(lastTick);

   if(!connected)
   {
      DashboardData.VPS.SetStatus("OFFLINE");
   }
   else
   if(!serverAlive)
   {
      DashboardData.VPS.SetStatus("NO TICK");
   }
   else
   if(vps)
   {
      DashboardData.VPS.SetStatus("MQL5 VPS");
   }
   else
   {
      DashboardData.VPS.SetStatus("ONLINE");
   }
}

void UpdateConfidence(){}

void UpdateNews()
{




   NewsEngine.Update();
   
   if(!NewsEngine.TradeAllowed())
{
   Print(
      "NEWS LOCK ACTIVE : ",
      NewsEngine.Event(),
      "  ",
      NewsEngine.Countdown(),
      " min"
   );
}
   

   
   

   DashboardData.News.SetScore(
      NewsEngine.Score());

   DashboardData.News.SetState(
      NewsEngine.State());

   DashboardData.News.SetImpact(
      NewsEngine.Impact());

   DashboardData.News.SetCurrency(
      NewsEngine.Currency());

   DashboardData.News.SetEvent(
      NewsEngine.Event());
      
      DashboardData.News.SetTime(
   TimeToString(
      NewsEngine.NextTime(),
      TIME_MINUTES
   )
);
      
      Print(
   "DATA -> ",
   DashboardData.News.State(),
   " | ",
   DashboardData.News.Impact(),
   " | ",
   DashboardData.News.Currency(),
   " | ",
   DashboardData.News.Event()
);





if(NewsEngine.NextTime()>0)
{
   DashboardData.News.SetNextTime(
      TimeToString(
         NewsEngine.NextTime(),
         TIME_MINUTES
      )
   );
}
else
{
   DashboardData.News.SetNextTime("--");
}


   DashboardData.News.SetCountdown(
      NewsEngine.Countdown());

   DashboardData.News.SetBeforeLock(
      NewsEngine.BeforeLock());

   DashboardData.News.SetAfterLock(
      NewsEngine.AfterLock());

   DashboardData.News.SetTradeAllowed(
      NewsEngine.TradeAllowed());

   DashboardData.News.SetFilterEnabled(
      NewsEngine.FilterEnabled());
      
      NewsUI.Update();
}



};

#endif