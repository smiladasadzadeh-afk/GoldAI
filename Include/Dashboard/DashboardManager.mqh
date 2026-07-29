#ifndef GOLD_DASHBOARD_MANAGER_MQH
#define GOLD_DASHBOARD_MANAGER_MQH


#include "DashboardData.mqh"
#include "DashboardRenderer.mqh"
#include "DashboardContextBuilder.mqh"
#include "DashboardAccountEngine.mqh"
#include "DashboardBrokerEngine.mqh"
#include "DashboardExecutionEngine.mqh"
#include "DashboardMarketEngine.mqh"
#include "DashboardAIEngine.mqh"
#include "DashboardConfidenceEngine.mqh"
#include "DashboardTradeEngine.mqh"
#include "DashboardMemoryEngine.mqh"
#include "DashboardDNAEngine.mqh"
#include "DashboardStatisticsEngine.mqh"
#include "DashboardVPSEngine.mqh"
#include "DashboardNewsEngine.mqh"


extern CDashboardData DashboardData;



class CDashboardManager
{

private:


   CDashboardRenderer Renderer;
   CDashboardContext m_context;
   CDashboardContextBuilder ContextBuilder;
   CDashboardAccountEngine AccountEngine;
   CDashboardBrokerEngine BrokerEngine;
   CDashboardExecutionEngine ExecutionEngine;
   CDashboardMarketEngine MarketEngine;
   CDashboardAIEngine AIEngine;
   CDashboardConfidenceEngine ConfidenceEngine;
   CDashboardTradeEngine TradeEngine;
   CDashboardMemoryEngine MemoryEngine;
   CDashboardDNAEngine DNAEngine;
   CDashboardStatisticsEngine StatisticsEngine;
   CDashboardVPSEngine VPSEngine;
   CDashboardNewsEngine NewsEngine;

public:

void SetContext(const CDashboardContext &ctx)
{
   m_context = ctx;
}

   void SetStatisticsEngine(CStatisticsEngine &engine)
   {
      ContextBuilder.SetStatisticsEngine(engine);
   }



   void Create()
   {
      Renderer.Create();
   }



   void Update()
   {


      //================================
      // Build Context
      //================================

      ContextBuilder.Build(m_context);



      //================================
      // m_context -> Engines
      //================================

      AccountEngine.Update(m_context);

      BrokerEngine.Update(m_context);

      ExecutionEngine.Update(m_context);

      MarketEngine.Update(m_context);

      AIEngine.Update(m_context);

      ConfidenceEngine.Update(m_context);

      TradeEngine.Update(m_context);

      MemoryEngine.Update(m_context);

      DNAEngine.Update(m_context);

      StatisticsEngine.Update(m_context);

      NewsEngine.Update(m_context);

      VPSEngine.Update(m_context);



      //================================
      // Data -> UI
      //================================


      Renderer.Update();



      ChartRedraw();

   }



   void Destroy()
   {
      ObjectsDeleteAll(
         0,
         "GAI_"
      );
   }


};


#endif