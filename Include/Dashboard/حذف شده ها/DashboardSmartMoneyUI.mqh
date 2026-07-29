#ifndef GOLD_DASHBOARD_SMARTMONEY_UI_MQH
#define GOLD_DASHBOARD_SMARTMONEY_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"

class CDashboardSmartMoneyUI
{
public:

void Create()
{
   int x=COL4;
   int y=ROW2;

   CreateTitle("SM_TITLE",x,y,"SMART MONEY");

   y+=22;

   CreateLabel("SM_L1",x,y,"Bias");
   CreateValue("SM_V1",x+105,y,"---");

   y+=18;

   CreateLabel("SM_L2",x,y,"Premium");
   CreateValue("SM_V2",x+105,y,"---");

   y+=18;

   CreateLabel("SM_L3",x,y,"Discount");
   CreateValue("SM_V3",x+105,y,"---");

   y+=18;

   CreateLabel("SM_L4",x,y,"Liquidity");
   CreateValue("SM_V4",x+105,y,"---");

   y+=18;

   CreateLabel("SM_L5",x,y,"EQH");
   CreateValue("SM_V5",x+105,y,"---");

   y+=18;

   CreateLabel("SM_L6",x,y,"EQL");
   CreateValue("SM_V6",x+105,y,"---");

   y+=18;

   CreateLabel("SM_L7",x,y,"Mitigation");
   CreateValue("SM_V7",x+105,y,"---");

   y+=18;

   CreateLabel("SM_L8",x,y,"OB State");
   CreateValue("SM_V8",x+105,y,"---");

   y+=18;

   CreateLabel("SM_L9",x,y,"Sweep");
   CreateValue("SM_V9",x+105,y,"---");
}

};

#endif