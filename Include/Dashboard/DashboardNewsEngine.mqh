#ifndef GOLD_DASHBOARD_NEWS_ENGINE_MQH
#define GOLD_DASHBOARD_NEWS_ENGINE_MQH

#include "DashboardContext.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardNewsEngine
{
public:

   void Update(CDashboardContext &ctx)
   {
      DashboardData.News.SetScore(ctx.NewsScore);

      DashboardData.News.SetState(ctx.NewsState);

      DashboardData.News.SetImpact(ctx.NewsImpact);

      DashboardData.News.SetCurrency(ctx.NewsCurrency);

      DashboardData.News.SetEvent(ctx.NewsEvent);

      DashboardData.News.SetTime(ctx.NewsTime);

      DashboardData.News.SetNextTime(ctx.NewsNextTime);

      DashboardData.News.SetCountdown(ctx.NewsCountdown);

      DashboardData.News.SetBeforeLock(ctx.NewsBeforeLock);

      DashboardData.News.SetAfterLock(ctx.NewsAfterLock);

      DashboardData.News.SetTradeAllowed(ctx.NewsTradeAllowed);

      DashboardData.News.SetFilterEnabled(ctx.NewsFilterEnabled);
   }
};

#endif