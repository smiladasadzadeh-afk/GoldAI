#ifndef GOLD_DASHBOARD_SIGNAL_UI_MQH
#define GOLD_DASHBOARD_SIGNAL_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"

class CDashboardSignalUI
{
public:

void Create()
{
   int x=COL4;
   int y=ROW1;

   CreateTitle("SIG_TITLE",x,y,"SIGNAL ENGINE");

   y+=22;

   CreateLabel("SIG_L1",x,y,"Trend");
   CreateValue("SIG_V1",x+105,y,"---");

   y+=18;

   CreateLabel("SIG_L2",x,y,"CHOCH");
   CreateValue("SIG_V2",x+105,y,"---");

   y+=18;

   CreateLabel("SIG_L3",x,y,"BOS");
   CreateValue("SIG_V3",x+105,y,"---");

   y+=18;

   CreateLabel("SIG_L4",x,y,"FVG");
   CreateValue("SIG_V4",x+105,y,"---");

   y+=18;

   CreateLabel("SIG_L5",x,y,"Order Block");
   CreateValue("SIG_V5",x+105,y,"---");

   y+=18;

   CreateLabel("SIG_L6",x,y,"Liquidity");
   CreateValue("SIG_V6",x+105,y,"---");

   y+=18;

   CreateLabel("SIG_L7",x,y,"Entry");
   CreateValue("SIG_V7",x+105,y,"---");

   y+=18;

   CreateLabel("SIG_L8",x,y,"Buy Score");
   CreateValue("SIG_V8",x+105,y,"0");

   y+=18;

   CreateLabel("SIG_L9",x,y,"Sell Score");
   CreateValue("SIG_V9",x+105,y,"0");
}

};

#endif