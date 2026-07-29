#ifndef GOLD_DASHBOARD_HEALTH_UI_MQH
#define GOLD_DASHBOARD_HEALTH_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"

class CDashboardHealthUI
{
public:

void Create()
{
   int x=COL4;
   int y=ROW4;

   CreateTitle("HEALTH_TITLE",x,y,"ACCOUNT HEALTH");

   y+=22;

   CreateLabel("HL_L1",x,y,"Health");
   CreateValue("HL_V1",x+105,y,"---");

   y+=18;

   CreateLabel("HL_L2",x,y,"Risk");
   CreateValue("HL_V2",x+105,y,"---");

   y+=18;

   CreateLabel("HL_L3",x,y,"Margin");
   CreateValue("HL_V3",x+105,y,"---");

   y+=18;

   CreateLabel("HL_L4",x,y,"Free");
   CreateValue("HL_V4",x+105,y,"---");

   y+=18;

   CreateLabel("HL_L5",x,y,"Drawdown");
   CreateValue("HL_V5",x+105,y,"---");

   y+=18;

   CreateLabel("HL_L6",x,y,"Protection");
   CreateValue("HL_V6",x+105,y,"---");

   y+=18;

   CreateLabel("HL_L7",x,y,"Recovery");
   CreateValue("HL_V7",x+105,y,"---");

   y+=18;

   CreateLabel("HL_L8",x,y,"AI Safety");
   CreateValue("HL_V8",x+105,y,"---");

   y+=18;

   CreateLabel("HL_L9",x,y,"Overall");
   CreateValue("HL_V9",x+105,y,"---");
}

};

#endif