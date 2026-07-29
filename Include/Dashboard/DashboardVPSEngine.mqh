#ifndef GOLD_DASHBOARD_VPS_ENGINE_MQH
#define GOLD_DASHBOARD_VPS_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardVPSEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.VPS.SetPing(ctx.Ping);

      DashboardData.VPS.SetLastTickDelay(ctx.Latency);

      DashboardData.VPS.SetConnectionQuality(ctx.ConnectionQuality);

      DashboardData.VPS.SetLastTick(ctx.LastTick);

      DashboardData.VPS.SetLastTrade(ctx.LastTrade);

      DashboardData.VPS.SetConnected(ctx.Connected);

      DashboardData.VPS.SetServerAlive(ctx.ServerAlive);

      DashboardData.VPS.SetTerminalOnline(ctx.TerminalOnline);

      DashboardData.VPS.SetVPSDetected(ctx.VPSDetected);

      DashboardData.VPS.SetStatus(ctx.VPSStatus);

      DashboardData.VPS.SetQuality(ctx.VPSQuality);
   }
};

#endif