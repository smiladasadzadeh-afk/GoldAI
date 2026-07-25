#ifndef GOLD_DASHBOARD_MEMORY_UI_MQH
#define GOLD_DASHBOARD_MEMORY_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardMemoryUI
{
public:

void Create()
{
   int x=COL1;
   int y=ROW3;

   CreateTitle("MEM_TITLE",x,y,"MEMORY");

   y+=22;

   CreateLabel("MEM_L1",x,y,"Bull BOS");
   CreateValue("MEM_V1",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L2",x,y,"Bear BOS");
   CreateValue("MEM_V2",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L3",x,y,"Bull CHoCH");
   CreateValue("MEM_V3",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L4",x,y,"Bear CHoCH");
   CreateValue("MEM_V4",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L5",x,y,"Buy Sweep");
   CreateValue("MEM_V5",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L6",x,y,"Sell Sweep");
   CreateValue("MEM_V6",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L7",x,y,"Bull OB");
   CreateValue("MEM_V7",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L8",x,y,"Bear OB");
   CreateValue("MEM_V8",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L9",x,y,"Bull FVG");
   CreateValue("MEM_V9",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L10",x,y,"Bear FVG");
   CreateValue("MEM_V10",x+120,y,"-");

   y+=18;

   CreateLabel("MEM_L11",x,y,"Patterns");
   CreateValue("MEM_V11",x+120,y,"0");

   y+=18;

   CreateLabel("MEM_L12",x,y,"Fake Break");
   CreateValue("MEM_V12",x+120,y,"0");

   y+=18;

   CreateLabel("MEM_L13",x,y,"Strength");
   CreateValue("MEM_V13",x+120,y,"0%");

   y+=18;

   CreateLabel("MEM_L14",x,y,"Quality");
   CreateStatus("MEM_V14",x+120,y,"UNKNOWN",clrSilver);

   y+=18;

   CreateLabel("MEM_L15",x,y,"Ready");
   CreateLamp("MEM_V15",x+120,y,clrRed);
}

void Update()
{
   UpdateValue("MEM_V1",IntegerToString(DashboardData.Memory.BullBOSAge()));
   UpdateValue("MEM_V2",IntegerToString(DashboardData.Memory.BearBOSAge()));

   UpdateValue("MEM_V3",IntegerToString(DashboardData.Memory.BullCHoCHAge()));
   UpdateValue("MEM_V4",IntegerToString(DashboardData.Memory.BearCHoCHAge()));

   UpdateValue("MEM_V5",IntegerToString(DashboardData.Memory.BuySweepAge()));
   UpdateValue("MEM_V6",IntegerToString(DashboardData.Memory.SellSweepAge()));

   UpdateValue("MEM_V7",IntegerToString(DashboardData.Memory.BullOBAge()));
   UpdateValue("MEM_V8",IntegerToString(DashboardData.Memory.BearOBAge()));

   UpdateValue("MEM_V9",IntegerToString(DashboardData.Memory.BullFVGAge()));
   UpdateValue("MEM_V10",IntegerToString(DashboardData.Memory.BearFVGAge()));

   UpdateValue("MEM_V11",IntegerToString(DashboardData.Memory.PatternCount()));

   UpdateValue("MEM_V12",IntegerToString(DashboardData.Memory.FakeBreaks()));

   UpdateValue("MEM_V13",
      IntegerToString(DashboardData.Memory.Strength())+"%");

   color qclr=clrSilver;

   if(DashboardData.Memory.Quality()=="EXCELLENT")
      qclr=clrLime;

   else if(DashboardData.Memory.Quality()=="GOOD")
      qclr=clrGreen;

   else if(DashboardData.Memory.Quality()=="NORMAL")
      qclr=clrOrange;

   else if(DashboardData.Memory.Quality()=="WEAK")
      qclr=clrRed;

   UpdateStatus(
      "MEM_V14",
      DashboardData.Memory.Quality(),
      qclr);

   UpdateLamp(
      "MEM_V15",
      DashboardData.Memory.Ready()
      ?
      clrLime
      :
      clrRed);
}

};

#endif