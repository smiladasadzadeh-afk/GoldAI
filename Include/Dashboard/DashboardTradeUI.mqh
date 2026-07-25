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
   int x=COL4;
   int y=ROW2;

   CreateTitle("TR_TITLE",x,y,"TRADE");

   y+=22;

   CreateLabel("TR_L1",x,y,"Signal");
   CreateValue("TR_V1",x+105,y,"---");

   y+=18;

   CreateLabel("TR_L2",x,y,"Positions");
   CreateValue("TR_V2",x+105,y,"0");

   y+=18;

   CreateLabel("TR_L3",x,y,"Lot");
   CreateValue("TR_V3",x+105,y,"0");

   y+=18;

   CreateLabel("TR_L4",x,y,"SL");
   CreateValue("TR_V4",x+105,y,"0");

   y+=18;

   CreateLabel("TR_L5",x,y,"TP");
   CreateValue("TR_V5",x+105,y,"0");

   y+=18;

   CreateLabel("TR_L6",x,y,"Floating");
   CreateValue("TR_V6",x+105,y,"0");

   y+=18;

   CreateLabel("TR_L7",x,y,"Today");
   CreateValue("TR_V7",x+105,y,"0");

   y+=18;

   CreateLabel("TR_L8",x,y,"Drawdown");
   CreateValue("TR_V8",x+105,y,"0");
}

void Update()
{
   UpdateValue("TR_V1",DashboardData.Trade.Signal());

   UpdateValue("TR_V2",IntegerToString(DashboardData.Trade.Positions()));

   UpdateValue("TR_V3",DoubleToString(DashboardData.Trade.Lot(),2));

   UpdateValue("TR_V4",DoubleToString(DashboardData.Trade.SL(),2));

   UpdateValue("TR_V5",DoubleToString(DashboardData.Trade.TP(),2));

   UpdateValue("TR_V6",DoubleToString(DashboardData.Trade.Floating(),2));

   UpdateValue("TR_V7",DoubleToString(DashboardData.Trade.Daily(),2));

   UpdateValue("TR_V8",DoubleToString(DashboardData.Trade.Drawdown(),2));
}

};

#endif