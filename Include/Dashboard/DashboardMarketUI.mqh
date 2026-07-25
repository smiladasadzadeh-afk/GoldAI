#ifndef GOLD_DASHBOARD_MARKET_UI_MQH
#define GOLD_DASHBOARD_MARKET_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardMarketUI
{
public:

void Create()
{
   int x=COL3;
   int y=ROW2;

   CreateTitle("MKT_TITLE",x,y,"MARKET");

   y+=22;

   CreateLabel("MKT_L1",x,y,"Price");
   CreateValue("MKT_V1",x+105,y,"---");

   y+=18;

   CreateLabel("MKT_L2",x,y,"Spread");
   CreateValue("MKT_V2",x+105,y,"---");

   y+=18;

   CreateLabel("MKT_L3",x,y,"ATR");
   CreateValue("MKT_V3",x+105,y,"---");

   y+=18;

   CreateLabel("MKT_L4",x,y,"Session");
   CreateValue("MKT_V4",x+105,y,"---");

   y+=18;

   CreateLabel("MKT_L5",x,y,"KillZone");
   CreateValue("MKT_V5",x+105,y,"---");

   y+=18;

   CreateLabel("MKT_L6",x,y,"Trend");
   CreateValue("MKT_V6",x+105,y,"---");

   y+=18;

   CreateLabel("MKT_L7",x,y,"State");
   CreateValue("MKT_V7",x+105,y,"---");
}

void Update()
{
   UpdateValue(
      "MKT_V1",
      DoubleToString(DashboardData.Market.Price(),2)
   );

   UpdateValue(
      "MKT_V2",
      DoubleToString(DashboardData.Market.Spread(),1)
   );

   UpdateValue(
      "MKT_V3",
      DoubleToString(DashboardData.Market.ATR(),2)
   );

   UpdateValue(
      "MKT_V4",
      DashboardData.Market.Session()
   );

   UpdateValue(
      "MKT_V5",
      DashboardData.Market.KillZone()
   );

   UpdateValue(
      "MKT_V6",
      DashboardData.Market.Trend()
   );

   UpdateValue(
      "MKT_V7",
      DashboardData.Market.State()
   );
}

};

#endif