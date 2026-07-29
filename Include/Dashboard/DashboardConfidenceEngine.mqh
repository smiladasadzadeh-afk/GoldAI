#ifndef GOLD_DASHBOARD_CONFIDENCE_ENGINE_MQH
#define GOLD_DASHBOARD_CONFIDENCE_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardConfidenceEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.Confidence.SetScore(ctx.Score);

      DashboardData.Confidence.SetConfidence(ctx.Confidence);

      DashboardData.Confidence.SetTradeAllowed(ctx.TradeAllowed);

      DashboardData.Confidence.SetReason(ctx.Reason);

      DashboardData.Confidence.UpdateLevel();
   }

};

#endif