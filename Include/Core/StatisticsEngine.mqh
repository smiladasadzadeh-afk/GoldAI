#ifndef GOLD_STATISTICS_ENGINE_MQH
#define GOLD_STATISTICS_ENGINE_MQH

class CStatisticsEngine
{
private:

   int    m_totalTrades;
   int    m_winTrades;
   int    m_lossTrades;

   double m_grossProfit;
   double m_grossLoss;

   double m_netProfit;
   double m_profitFactor;
   double m_winRate;
   double m_drawdown;
   double m_dailyProfit;

public:

   CStatisticsEngine()
   {
      Reset();
   }

   void Reset()
   {
      m_totalTrades=0;
      m_winTrades=0;
      m_lossTrades=0;

      m_grossProfit=0;
      m_grossLoss=0;

      m_netProfit=0;
      m_profitFactor=0;
      m_winRate=0;
      m_drawdown=0;
      m_dailyProfit=0;
   }

void Update()
{
   Reset();

   if(!HistorySelect(0,TimeCurrent()))
      return;

   double balancePeak=AccountInfoDouble(ACCOUNT_BALANCE);

   int deals=(int)HistoryDealsTotal();

   for(int i=0;i<deals;i++)
   {
      ulong ticket=HistoryDealGetTicket(i);

      if(ticket==0)
         continue;

      if((ENUM_DEAL_ENTRY)HistoryDealGetInteger(ticket,DEAL_ENTRY)!=DEAL_ENTRY_OUT)
         continue;

      double profit=HistoryDealGetDouble(ticket,DEAL_PROFIT);
      datetime dealTime=(datetime)HistoryDealGetInteger(ticket,DEAL_TIME);

MqlDateTime now;
MqlDateTime deal;

TimeToStruct(TimeCurrent(),now);
TimeToStruct(dealTime,deal);

if(now.year==deal.year &&
   now.mon==deal.mon &&
   now.day==deal.day)
{
   m_dailyProfit+=profit;
}


      m_totalTrades++;

      if(profit>=0)
      {
         m_winTrades++;
         m_grossProfit+=profit;
      }
      else
      {
         m_lossTrades++;
         m_grossLoss+=MathAbs(profit);
      }

      m_netProfit=m_grossProfit-m_grossLoss;

      double equity=balancePeak+m_netProfit;

      if(equity>balancePeak)
         balancePeak=equity;

      double dd=balancePeak-equity;

      if(dd>m_drawdown)
         m_drawdown=dd;
         
         
   }

   if(m_totalTrades>0)
      m_winRate=100.0*m_winTrades/m_totalTrades;

   if(m_grossLoss>0.0)
      m_profitFactor=m_grossProfit/m_grossLoss;
   else
      m_profitFactor=0;
      
      
}
double GrossProfit(){ return m_grossProfit; }
double GrossLoss(){ return m_grossLoss; }
double DailyProfit()
{
   return m_dailyProfit;
}
int TotalTrades()
{
   return m_totalTrades;
}

int TotalWins()
{
   return m_winTrades;
}

int TotalLosses()
{
   return m_lossTrades;
}

double WinRate()
{
   return m_winRate;
}

double ProfitFactor()
{
   return m_profitFactor;
}

double NetProfit()
{
   return m_netProfit;
}

double Drawdown()
{
   return m_drawdown;
}
};

#endif