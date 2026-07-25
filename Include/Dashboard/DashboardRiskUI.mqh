#ifndef GOLD_DASHBOARD_RISK_UI_MQH
#define GOLD_DASHBOARD_RISK_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"

class CDashboardRiskUI
{
public:

void Create()
{
   int x=COL3;
   int y=ROW3;

   CreateTitle("RISK_TITLE",x,y,"RISK MANAGER");

   y+=22;

   CreateLabel("RISK_L1",x,y,"Risk Mode");
   CreateValue("RISK_V1",x+105,y,"---");

   y+=18;

   CreateLabel("RISK_L2",x,y,"Lot Size");
   CreateValue("RISK_V2",x+105,y,"---");

   y+=18;

   CreateLabel("RISK_L3",x,y,"Daily Risk");
   CreateValue("RISK_V3",x+105,y,"---");

   y+=18;

   CreateLabel("RISK_L4",x,y,"Open Risk");
   CreateValue("RISK_V4",x+105,y,"---");

   y+=18;

   CreateLabel("RISK_L5",x,y,"Margin");
   CreateValue("RISK_V5",x+105,y,"---");

   y+=18;

   CreateLabel("RISK_L6",x,y,"Drawdown");
   CreateValue("RISK_V6",x+105,y,"---");

   y+=18;

   CreateLabel("RISK_L7",x,y,"Protection");
   CreateValue("RISK_V7",x+105,y,"---");

   y+=18;

   CreateLabel("RISK_L8",x,y,"Recovery");
   CreateValue("RISK_V8",x+105,y,"---");

   y+=18;

   CreateLabel("RISK_L9",x,y,"Status");
   CreateValue("RISK_V9",x+105,y,"---");
}

};

#endif