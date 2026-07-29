#ifndef GOLD_DASHBOARD_VPS_UI_MQH
#define GOLD_DASHBOARD_VPS_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;


class CDashboardVPSUI
{
public:

void Create()
{
int x = COL4;
int y = ROW3;

CreateTitle("VPS_TITLE",x,y,"VPS");

y+=22;

CreateLabel("VPS_L1",x,y,"Connection");
CreateValue("VPS_V1",x+105,y,"---");

y+=18;

CreateLabel("VPS_L2",x,y,"Ping");
CreateValue("VPS_V2",x+105,y,"---");

y+=18;

CreateLabel("VPS_L3",x,y,"CPU");
CreateValue("VPS_V3",x+105,y,"---");

y+=18;

CreateLabel("VPS_L4",x,y,"RAM");
CreateValue("VPS_V4",x+105,y,"---");

y+=18;

CreateLabel("VPS_L5",x,y,"Disk");
CreateValue("VPS_V5",x+105,y,"---");

y+=18;

CreateLabel("VPS_L6",x,y,"Network");
CreateValue("VPS_V6",x+105,y,"---");

y+=18;

CreateLabel("VPS_L7",x,y,"Terminal");
CreateValue("VPS_V7",x+105,y,"---");

y+=18;

CreateLabel("VPS_L8",x,y,"Uptime");
CreateValue("VPS_V8",x+105,y,"---");
}

void Update()
{
UpdateValue(
   "VPS_V1",
   DashboardData.VPS.Connected() ? "ONLINE" : "OFFLINE"
);

UpdateValue(
   "VPS_V2",
   DoubleToString(DashboardData.VPS.Ping(),0)+" ms"
);

UpdateValue(
   "VPS_V3",
   DoubleToString(DashboardData.VPS.LastTickDelay(),0)+" ms"
);

UpdateValue(
   "VPS_V4",
   DoubleToString(DashboardData.VPS.ConnectionQuality(),0)+" %"
);

UpdateValue(
   "VPS_V5",
   DashboardData.VPS.ServerAlive() ? "YES" : "NO"
);

UpdateValue(
   "VPS_V6",
   DashboardData.VPS.TerminalOnline() ? "ONLINE" : "OFFLINE"
);

UpdateValue(
   "VPS_V7",
   DashboardData.VPS.VPSDetected() ? "DETECTED" : "LOCAL"
);

UpdateValue(
   "VPS_V8",
   DashboardData.VPS.Status()
);
}

};

#endif
