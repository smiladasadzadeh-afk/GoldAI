#ifndef GOLD_DASHBOARD_RENDERER_MQH
#define GOLD_DASHBOARD_RENDERER_MQH

#include "DashboardAccountUI.mqh"
#include "DashboardBrokerUI.mqh"
#include "DashboardExecutionUI.mqh"
#include "DashboardAIUI.mqh"
#include "DashboardConfidenceUI.mqh"
#include "DashboardMarketUI.mqh"
#include "DashboardTradeUI.mqh"
#include "DashboardMemoryUI.mqh"
#include "DashboardDNAUI.mqh"
#include "DashboardStatisticsUI.mqh"
#include "DashboardNewsUI.mqh"
#include "DashboardVPSUI.mqh"

class CDashboardRenderer
{
private:

   CDashboardAccountUI      AccountUI;
   CDashboardBrokerUI       BrokerUI;
   CDashboardExecutionUI    ExecutionUI;
   CDashboardAIUI           AIUI;
   CDashboardConfidenceUI   ConfidenceUI;
   CDashboardMarketUI       MarketUI;
   CDashboardTradeUI        TradeUI;
   CDashboardMemoryUI       MemoryUI;
   CDashboardDNAUI          DNAUI;
   CDashboardStatisticsUI   StatisticsUI;
   CDashboardNewsUI         NewsUI;
   CDashboardVPSUI          VPSUI;

public:

   void Create()
   {
      AccountUI.Create();
      BrokerUI.Create();
      ExecutionUI.Create();
      AIUI.Create();
      ConfidenceUI.Create();
      MarketUI.Create();
      TradeUI.Create();
      MemoryUI.Create();
      DNAUI.Create();
      StatisticsUI.Create();
      NewsUI.Create();
      VPSUI.Create();
   }

   void Update()
   {
      AccountUI.Update();
      BrokerUI.Update();
      ExecutionUI.Update();
      AIUI.Update();
      ConfidenceUI.Update();
      MarketUI.Update();
      TradeUI.Update();
      MemoryUI.Update();
      DNAUI.Update();
      StatisticsUI.Update();
      NewsUI.Update();
      VPSUI.Update();
   }
};
#endif