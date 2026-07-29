#ifndef GOLD_DASHBOARD_TRADE_UI_MQH
#define GOLD_DASHBOARD_TRADE_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardTradeUI
{

public:

void Create()
{
int x=COL1;
int y=ROW2;

CreateTitle("TRADE_TITLE",x,y,"TRADE");

y+=26;

CreateLabel("TR_L1",x,y,"Open Positions");
CreateValue("TR_V1",x+105,y,"---");

y+=18;

CreateLabel("TR_L2",x,y,"Buy Positions");
CreateValue("TR_V2",x+105,y,"---");

y+=18;

CreateLabel("TR_L3",x,y,"Sell Positions");
CreateValue("TR_V3",x+105,y,"---");

y+=18;

CreateLabel("TR_L4",x,y,"Floating Profit");
CreateValue("TR_V4",x+105,y,"---");

y+=18;

CreateLabel("TR_L5",x,y,"Today Profit");
CreateValue("TR_V5",x+105,y,"---");

y+=18;

CreateLabel("TR_L6",x,y,"Today Loss");
CreateValue("TR_V6",x+105,y,"---");

y+=18;

CreateLabel("TR_L7",x,y,"Win Rate");
CreateValue("TR_V7",x+105,y,"---");

y+=18;

CreateLabel("TR_L8",x,y,"Profit Factor");
CreateValue("TR_V8",x+105,y,"---");

y+=18;

CreateLabel("TR_L9",x,y,"Drawdown");
CreateValue("TR_V9",x+105,y,"---");

}

void Update()
{
   UpdateValue(
      "TR_V1",
      IntegerToString(DashboardData.Trade.Positions())
   );

   UpdateValue(
      "TR_V2",
      IntegerToString(DashboardData.Trade.BuyPositions())
   );

   UpdateValue(
      "TR_V3",
      IntegerToString(DashboardData.Trade.SellPositions())
   );

   UpdateValue(
      "TR_V4",
      DoubleToString(DashboardData.Trade.Floating(),2)
   );

   UpdateValue(
      "TR_V5",
      DoubleToString(DashboardData.Trade.Daily(),2)
   );

   UpdateValue(
      "TR_V6",
      DoubleToString(DashboardData.Trade.DailyLoss(),2)
   );

   UpdateValue(
      "TR_V7",
      DoubleToString(DashboardData.Trade.WinRate(),1)+"%"
   );

   UpdateValue(
      "TR_V8",
      DoubleToString(DashboardData.Trade.ProfitFactor(),2)
   );

   UpdateValue(
      "TR_V9",
      DoubleToString(DashboardData.Trade.Drawdown(),2)+"%"
   );
}

};

#endif
