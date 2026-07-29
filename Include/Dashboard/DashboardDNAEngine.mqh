#ifndef GOLD_DASHBOARD_DNA_ENGINE_MQH
#define GOLD_DASHBOARD_DNA_ENGINE_MQH

#include "DashboardData.mqh"
#include "DashboardContext.mqh"

extern CDashboardData DashboardData;

class CDashboardDNAEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.DNA.SetScore(ctx.DNAScore);

      DashboardData.DNA.SetConfidence(ctx.DNAConfidence);

      DashboardData.DNA.SetState(ctx.DNAState);

      DashboardData.DNA.SetReason(ctx.DNAReason);
   }

};

#endif