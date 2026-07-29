#ifndef GOLD_DASHBOARD_MEMORY_ENGINE_MQH
#define GOLD_DASHBOARD_MEMORY_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardMemoryEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.Memory.SetBullBOSAge(ctx.BullBOSAge);
      DashboardData.Memory.SetBearBOSAge(ctx.BearBOSAge);

      DashboardData.Memory.SetBullCHoCHAge(ctx.BullCHoCHAge);
      DashboardData.Memory.SetBearCHoCHAge(ctx.BearCHoCHAge);

      DashboardData.Memory.SetBuySweepAge(ctx.BuySweepAge);
      DashboardData.Memory.SetSellSweepAge(ctx.SellSweepAge);

      DashboardData.Memory.SetBullOBAge(ctx.BullOBAge);
      DashboardData.Memory.SetBearOBAge(ctx.BearOBAge);

      DashboardData.Memory.SetBullFVGAge(ctx.BullFVGAge);
      DashboardData.Memory.SetBearFVGAge(ctx.BearFVGAge);

      DashboardData.Memory.SetPatternCount(ctx.PatternCount);
      DashboardData.Memory.SetFakeBreaks(ctx.FakeBreaks);

      DashboardData.Memory.SetStrength(ctx.Strength);

   }
};

#endif