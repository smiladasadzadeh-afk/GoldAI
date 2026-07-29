#ifndef GOLD_DASHBOARD_CONFIDENCE_UI_MQH
#define GOLD_DASHBOARD_CONFIDENCE_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardConfidenceUI
{

public:

void Create()
{
int x = COL2;
int y = ROW1;

CreateTitle("CONF_TITLE",x,y,"AI CONFIDENCE");

y+=26;

CreateLabel("CONF_L1",x,y,"Confidence");
CreateValue("CONF_V1",x+105,y,"0%");

y+=18;

CreateLabel("CONF_L2",x,y,"Score");
CreateValue("CONF_V2",x+105,y,"0");

y+=18;

CreateLabel("CONF_L3",x,y,"Buy Prob.");
CreateValue("CONF_V3",x+105,y,"0%");

y+=18;

CreateLabel("CONF_L4",x,y,"Sell Prob.");
CreateValue("CONF_V4",x+105,y,"0%");

y+=18;

CreateLabel("CONF_L5",x,y,"Strength");
CreateValue("CONF_V5",x+105,y,"---");

y+=18;

CreateLabel("CONF_L6",x,y,"Quality");
CreateValue("CONF_V6",x+105,y,"---");

y+=18;

CreateLabel("CONF_L7",x,y,"Ready");
CreateValue("CONF_V7",x+105,y,"NO");

y+=18;

CreateLabel("CONF_L8",x,y,"Pattern");
CreateValue("CONF_V8",x+105,y,"0");

y+=18;

CreateLabel("CONF_L9",x,y,"Fake Break");
CreateValue("CONF_V9",x+105,y,"0");

}

void Update()
{
   ObjectSetString(0,"CONF_V1",OBJPROP_TEXT,
      IntegerToString(DashboardData.Confidence.Confidence())+"%");

   ObjectSetString(0,"CONF_V2",OBJPROP_TEXT,
      DashboardData.Confidence.Level());

   ObjectSetString(0,"CONF_V3",OBJPROP_TEXT,
      IntegerToString(DashboardData.Confidence.Score()));

   ObjectSetString(0,"CONF_V4",OBJPROP_TEXT,
      IntegerToString(DashboardData.Confidence.SignalStrength()));

   ObjectSetString(0,"CONF_V5",OBJPROP_TEXT,
      IntegerToString(DashboardData.Confidence.EntryQuality()));

   ObjectSetString(0,"CONF_V6",OBJPROP_TEXT,
      IntegerToString(DashboardData.Confidence.MarketQuality()));

   ObjectSetString(0,"CONF_V7",OBJPROP_TEXT,
      IntegerToString(DashboardData.Confidence.TradeQuality()));

   ObjectSetString(0,"CONF_V8",OBJPROP_TEXT,
      DashboardData.Confidence.TradeAllowed() ? "YES" : "NO");
}

};

#endif
