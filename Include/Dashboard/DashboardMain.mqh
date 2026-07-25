#ifndef GOLD_DASHBOARD_MAIN_MQH
#define GOLD_DASHBOARD_MAIN_MQH

#include "DashboardPanel.mqh"
#include "DashboardBars.mqh"
#include "DashboardStatus.mqh"
#include "DashboardInfo.mqh"
#include "DashboardAuto.mqh"
#include "DashboardManager.mqh"

#include "DashboardAccountUI.mqh"
#include "DashboardBrokerUI.mqh"
#include "DashboardExecutionUI.mqh"
#include "DashboardAIUI.mqh"
#include "DashboardUpdater.mqh"
#include "DashboardConfidenceUI.mqh"
#include "DashboardVPSUI.mqh"
#include "DashboardMarketUI.mqh"
#include "DashboardTradeUI.mqh"
#include "DashboardMemoryUI.mqh"
#include "DashboardStatisticsUI.mqh"
#include "DashboardDNAUI.mqh"
#include "DashboardNewsUI.mqh"
class CGoldDashboard
{

private:

CDashboardPanel Panel;
//CDashboardBars Bars;
CDashboardStatus Status;
CDashboardInfo Info;
CDashboardAuto Auto;

CDashboardAccountUI AccountUI;
CDashboardBrokerUI BrokerUI;
CDashboardExecutionUI ExecutionUI;
CDashboardAIUI AI;
CDashboardUpdater Updater;
CDashboardConfidenceUI ConfidenceUI;
CDashboardVPSUI VPSUI;
CDashboardMarketUI MarketUI;
CDashboardTradeUI TradeUI;
CDashboardMemoryUI MemoryUI;
CDashboardStatisticsUI StatisticsUI;
CDashboardDNAUI DNAUI;
CDashboardNewsUI NewsUI;
CDashboardManager Manager;
bool created;

public:

CGoldDashboard()
{
created=false;
}

void Create()
{

if(created)
return;

//Panel.Create();
//
////Bars.Create();
//
//Status.Create();
//
//Info.Create();
//
//Auto.Create();


AccountUI.Create();



BrokerUI.Create();

ExecutionUI.Create();

AI.Create();

ConfidenceUI.Create();

VPSUI.Create();

MarketUI.Create();

TradeUI.Create();

MemoryUI.Create();

StatisticsUI.Create();

DNAUI.Create();

NewsUI.Create();

created=true;

}

void Update(

string symbol,
double price,
double spread,
double atr,
int atrScore,
int score,
int confidence,
string session,
string killZone,
string trend,
string decision,
int buyProbability,
int sellProbability,
int openPositions,
double floatingProfit,
double dailyProfit,
double winRate,
double profitFactor,
double drawdown,
double nextLot,
double nextSL,
double nextTP,
bool bos,
bool choch,
bool liquidity,
bool ob,
bool fvg,
bool fvdl,
bool manipulation,
bool expansion,
bool equalLevels,
bool sequence,
bool news

)
{

Updater.Update();

if(!created)
   Create();

//Bars.Update();

AI.Update();

ConfidenceUI.Update();

//Panel.SetSignal(decision);
//
//if(decision=="BUY")
//   Panel.SetState("BUY READY",clrLime);
//else
//if(decision=="SELL")
//   Panel.SetState("SELL READY",clrTomato);
//else
//   Panel.SetState("SCANNING...",clrDeepSkyBlue);
//
//Panel.SetClock();

AccountUI.Update();

BrokerUI.Update();

ExecutionUI.Update();

VPSUI.Update();

MarketUI.Update();

TradeUI.Update();

MemoryUI.Update();

StatisticsUI.Update();

DNAUI.Update();

NewsUI.Update();

ChartRedraw();

}

//==================================================

void Refresh()
{

if(!created)
return;

ChartRedraw();

}

//==================================================

void Destroy()
{

string prefix[]=
{

"GD_",

"BAR_",

"TXT_",

"LAMP_",

"TITLE_",

"VALUE_",

"LBL_",

"INFO_"

};

int total=ObjectsTotal(0);

for(int i=total-1;i>=0;i--)
{

string name=ObjectName(0,i);

for(int j=0;j<ArraySize(prefix);j++)
{

if(StringFind(name,prefix[j])==0)
{

ObjectDelete(0,name);

break;
}

}

}

created=false;

}


//==================================================
// SHOW
//==================================================

void Show()
{

string prefix[]=
{

"GD_",

"BAR_",

"TXT_",

"LAMP_",

"TITLE_",

"VALUE_",

"LBL_",

"INFO_"

};

int total=ObjectsTotal(0);

for(int i=0;i<total;i++)
{

string name=ObjectName(0,i);

for(int j=0;j<ArraySize(prefix);j++)
{

if(StringFind(name,prefix[j])==0)
{

ObjectSetInteger(
0,
name,
OBJPROP_HIDDEN,
false
);

break;

}

}

}

}

//==================================================
// HIDE
//==================================================

void Hide()
{

string prefix[]=
{

"GD_",

"BAR_",

"TXT_",

"LAMP_",

"TITLE_",

"VALUE_",

"LBL_",

"INFO_"

};

int total=ObjectsTotal(0);

for(int i=0;i<total;i++)
{

string name=ObjectName(0,i);

for(int j=0;j<ArraySize(prefix);j++)
{

if(StringFind(name,prefix[j])==0)
{

ObjectSetInteger(
0,
name,
OBJPROP_HIDDEN,
true
);

break;

}

}

}

}

//==================================================
// CREATED ?
//==================================================

bool Created()
{

return(created);

}

};

#endif