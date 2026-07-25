#ifndef GOLD_DASHBOARD_DNA_UI_MQH
#define GOLD_DASHBOARD_DNA_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardDNAUI
{

public:

void Create()
{

   int x = COL3;
   int y = ROW3;

   CreateTitle("DNA_TITLE",x,y,"DNA");

   y+=22;

   CreateLabel("DNA_L1",x,y,"Session");
   CreateValue("DNA_V1",x+105,y,"0");

   y+=18;

   CreateLabel("DNA_L2",x,y,"Volatility");
   CreateValue("DNA_V2",x+105,y,"0");

   y+=18;

   CreateLabel("DNA_L3",x,y,"ATR");
   CreateValue("DNA_V3",x+105,y,"0");

   y+=18;

   CreateLabel("DNA_L4",x,y,"KillZone");
   CreateValue("DNA_V4",x+105,y,"0");

   y+=18;

   CreateLabel("DNA_L5",x,y,"Trend");
   CreateValue("DNA_V5",x+105,y,"0");

   y+=18;

   CreateLabel("DNA_L6",x,y,"Liquidity");
   CreateValue("DNA_V6",x+105,y,"0");

   y+=18;

   CreateLabel("DNA_L7",x,y,"OB");
   CreateValue("DNA_V7",x+105,y,"0");

   y+=18;

   CreateLabel("DNA_L8",x,y,"FVG");
   CreateValue("DNA_V8",x+105,y,"0");

   y+=18;

   CreateLabel("DNA_L9",x,y,"Sequence");
   CreateValue("DNA_V9",x+105,y,"0");

   y+=18;

   CreateLabel("DNA_L10",x,y,"News");
   CreateValue("DNA_V10",x+105,y,"0");

   y+=18;

   CreateSeparator("DNA_SEP",x,y,145);

   y+=8;

   CreateLabel("DNA_L11",x,y,"TOTAL");
   CreateValue("DNA_V11",x+105,y,"0");

}

void Update()
{

   UpdateValue("DNA_V1",IntegerToString(DashboardData.DNA.Session()));

   UpdateValue("DNA_V2",IntegerToString(DashboardData.DNA.Volatility()));

   UpdateValue("DNA_V3",IntegerToString(DashboardData.DNA.ATR()));

   UpdateValue("DNA_V4",IntegerToString(DashboardData.DNA.KillZone()));

   UpdateValue("DNA_V5",IntegerToString(DashboardData.DNA.Trend()));

   UpdateValue("DNA_V6",IntegerToString(DashboardData.DNA.Liquidity()));

   UpdateValue("DNA_V7",IntegerToString(DashboardData.DNA.OB()));

   UpdateValue("DNA_V8",IntegerToString(DashboardData.DNA.FVG()));

   UpdateValue("DNA_V9",IntegerToString(DashboardData.DNA.Sequence()));

   UpdateValue("DNA_V10",IntegerToString(DashboardData.DNA.News()));

   UpdateValue("DNA_V11",IntegerToString(DashboardData.DNA.Total()));

}

};

#endif