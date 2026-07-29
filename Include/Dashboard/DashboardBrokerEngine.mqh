#ifndef GOLD_DASHBOARD_BROKER_ENGINE_MQH
#define GOLD_DASHBOARD_BROKER_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardBrokerEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.Broker.SetServer(ctx.Server);

      DashboardData.Broker.SetCompany(ctx.Company);

      DashboardData.Broker.SetConnected(ctx.Connected);

      DashboardData.Broker.SetTradeAllowed(ctx.TradeAllowedTerminal);

      DashboardData.Broker.SetMarketOpen(ctx.MarketOpen);

      DashboardData.Broker.SetSymbolSelected(ctx.SymbolSelected);

      DashboardData.Broker.SetSymbolTrade(ctx.SymbolTrade);

      DashboardData.Broker.SetSymbolVisible(ctx.SymbolVisible);

      DashboardData.Broker.SetDigits(ctx.Digits);

      DashboardData.Broker.SetTickSize(ctx.TickSize);

      DashboardData.Broker.SetTickValue(ctx.TickValue);

      DashboardData.Broker.SetContractSize(ctx.ContractSize);

      DashboardData.Broker.SetMinLot(ctx.MinLot);

      DashboardData.Broker.SetMaxLot(ctx.MaxLot);

      DashboardData.Broker.SetLotStep(ctx.LotStep);
   }
};

#endif