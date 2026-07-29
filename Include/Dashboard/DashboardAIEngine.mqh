#ifndef GOLD_DASHBOARD_AI_ENGINE_MQH
#define GOLD_DASHBOARD_AI_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardAIEngine
{
public:

   void Update(const CDashboardContext &ctx)
   {
      DashboardData.AI.SetScore(ctx.Score);

      DashboardData.AI.SetConfidence(ctx.Confidence);

      DashboardData.AI.SetSignal(ctx.Signal);

      DashboardData.AI.SetTrend(ctx.Trend);

      DashboardData.AI.SetSession(ctx.Session);

      DashboardData.AI.SetStructure(ctx.Structure);

      DashboardData.AI.SetReason(ctx.Reason);

      DashboardData.AI.SetState(
         ctx.TradeAllowed ? "READY" : "WAIT"
      );
   }

};

#endif