#ifndef GOLD_DASHBOARD_NEWS_MQH
#define GOLD_DASHBOARD_NEWS_MQH

class CDashboardNews
{
private:

   int      m_score;

   string   m_state;

   string   m_impact;

   string   m_currency;

   string   m_event;
   
   string   m_time;

   string   m_nextTime;

   int      m_countdown;

   int      m_beforeLock;

   int      m_afterLock;

   bool     m_tradeAllowed;

   bool     m_filterEnabled;

public:

   CDashboardNews()
   {
      Reset();
   }

   //--------------------------------------------------------

   void Reset()
   {
      m_score          = 0;

      m_state          = "UNKNOWN";

      m_impact         = "-";

      m_currency       = "-";

      m_event          = "-";
      
      m_time           ="--:--";

      m_nextTime       = "--:--";

      m_countdown      = 0;

      m_beforeLock     = 0;

      m_afterLock      = 0;

      m_tradeAllowed   = true;

      m_filterEnabled  = false;
   }

   //--------------------------------------------------------
   // SETTERS
   //--------------------------------------------------------

   void SetScore(int v)
   {
      m_score=v;
   }

   void SetState(string v)
   {
      m_state=v;
   }

   void SetImpact(string v)
   {
      m_impact=v;
   }

   void SetCurrency(string v)
   {
      m_currency=v;
   }

   void SetEvent(string v)
   {
      m_event=v;
   }


void SetTime(string v)
{
   m_time=v;
}


   void SetNextTime(string v)
   {
      m_nextTime=v;
   }

   void SetCountdown(int v)
   {
      m_countdown=v;
   }

   void SetBeforeLock(int v)
   {
      m_beforeLock=v;
   }

   void SetAfterLock(int v)
   {
      m_afterLock=v;
   }

   void SetTradeAllowed(bool v)
   {
      m_tradeAllowed=v;
   }

   void SetFilterEnabled(bool v)
   {
      m_filterEnabled=v;
   }

   //--------------------------------------------------------
   // GETTERS
   //--------------------------------------------------------

   int Score() const
   {
      return m_score;
   }

   string State() const
   {
      return m_state;
   }

   string Impact() const
   {
      return m_impact;
   }

   string Currency() const
   {
      return m_currency;
   }

   string Event() const
   {
      return m_event;
   }
   
   string Time() const
{
   return m_time;
}


   string NextTime() const
   {
      return m_nextTime;
   }

   int Countdown() const
   {
      return m_countdown;
   }

   int BeforeLock() const
   {
      return m_beforeLock;
   }

   int AfterLock() const
   {
      return m_afterLock;
   }

   bool TradeAllowed() const
   {
      return m_tradeAllowed;
   }

   bool FilterEnabled() const
   {
      return m_filterEnabled;
   }

//==================================================
// EXTRA GETTERS FOR DASHBOARD
//==================================================

int NewsScore() const
{
   return m_score;
}

bool TradingAllowed() const
{
   return m_tradeAllowed;
}

string Freeze() const
{
   return (m_beforeLock>0 ? "ON" : "OFF");
}

string Resume() const
{
   if(m_afterLock<=0)
      return "--";

   return IntegerToString(m_afterLock)+"m";
}

string Filter() const
{
   return (m_filterEnabled ? "ACTIVE" : "OFF");
}

string Risk() const
{
   if(m_impact=="HIGH")
      return "HIGH";

   if(m_impact=="MEDIUM")
      return "MEDIUM";

   return "LOW";
}

int HighImpactCount() const
{
   return (m_impact=="HIGH");
}

string NextEvent() const
{
   return m_event;
}

int MinutesToNews() const
{
   return m_countdown;
}

};

#endif