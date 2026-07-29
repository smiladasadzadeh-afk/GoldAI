#ifndef GOLD_DASHBOARD_EXECUTION_ENGINE_MQH
#define GOLD_DASHBOARD_EXECUTION_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardExecutionEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.Execution.SetSpread(ctx.Spread);

      DashboardData.Execution.SetSlippage(ctx.Slippage);

      DashboardData.Execution.SetLatency(ctx.Latency);

      DashboardData.Execution.SetFillSpeed(ctx.FillSpeed);

      DashboardData.Execution.SetExecutionTime(ctx.ExecutionTime);

      DashboardData.Execution.SetTradeAllowed(ctx.TradeAllowedTerminal);

      DashboardData.Execution.SetMarketOpen(ctx.MarketOpen);

      DashboardData.Execution.SetSymbolReady(ctx.SymbolReady);

      DashboardData.Execution.SetServerConnected(ctx.Connected);

      DashboardData.Execution.SetSpreadState(ctx.SpreadState);

      DashboardData.Execution.SetPingState(ctx.PingState);

      DashboardData.Execution.SetExecutionState(ctx.ExecutionState);

      DashboardData.Execution.SetFillQuality(ctx.FillQuality);

      DashboardData.Execution.SetHealth(ctx.ExecutionHealth);

      DashboardData.Execution.SetPing(ctx.Ping);

      DashboardData.Execution.SetAverageSpread(ctx.AverageSpread);

      DashboardData.Execution.SetAverageSlippage(ctx.AverageSlippage);

      DashboardData.Execution.SetAverageExecution(ctx.AverageExecution);

      DashboardData.Execution.SetRequotes(ctx.Requotes);

      DashboardData.Execution.SetRejects(ctx.Rejects);

      DashboardData.Execution.SetPartialFills(ctx.PartialFills);

      DashboardData.Execution.SetTotalOrders(ctx.TotalOrders);

      DashboardData.Execution.SetTotalDeals(ctx.TotalDeals);
   }
};

#endif