#ifndef GOLD_DASHBOARD_STATISTICS_UI_MQH
#define GOLD_DASHBOARD_STATISTICS_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardStatisticsUI
{
public:

void Create()
{
   int x=COL3;
   int y=ROW3;

   CreateTitle("STAT_TITLE",x,y,"STATISTICS");

   y+=22;

   CreateLabel("STAT_L1",x,y,"Trades");
   CreateValue("STAT_V1",x+105,y,"0");

   y+=18;

   CreateLabel("STAT_L2",x,y,"Wins");
   CreateValue("STAT_V2",x+105,y,"0");

   y+=18;

   CreateLabel("STAT_L3",x,y,"Losses");
   CreateValue("STAT_V3",x+105,y,"0");

   y+=18;

   CreateLabel("STAT_L4",x,y,"WinRate");
   CreateValue("STAT_V4",x+105,y,"0%");

   y+=18;

   CreateLabel("STAT_L5",x,y,"PF");
   CreateValue("STAT_V5",x+105,y,"0");

   y+=18;

   CreateLabel("STAT_L6",x,y,"Net");
   CreateValue("STAT_V6",x+105,y,"0");

   y+=18;

   CreateLabel("STAT_L7",x,y,"Drawdown");
   CreateValue("STAT_V7",x+105,y,"0%");

   y+=18;

   CreateLabel("STAT_L8",x,y,"Status");
   CreateValue("STAT_V8",x+105,y,"READY");
}

void Update()
{
   UpdateValue("STAT_V1",IntegerToString(DashboardData.Statistics.Trades()));

   UpdateValue("STAT_V2",IntegerToString(DashboardData.Statistics.Wins()));

   UpdateValue("STAT_V3",IntegerToString(DashboardData.Statistics.Losses()));

   UpdateValue("STAT_V4",DoubleToString(DashboardData.Statistics.WinRate(),1)+"%");

   UpdateValue("STAT_V5",DoubleToString(DashboardData.Statistics.ProfitFactor(),2));

   UpdateValue("STAT_V6",DoubleToString(DashboardData.Statistics.NetProfit(),2));

   UpdateValue("STAT_V7",DoubleToString(DashboardData.Statistics.Drawdown(),1)+"%");

   UpdateValue("STAT_V8","LIVE");
}

};

#endif
