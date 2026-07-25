#ifndef GOLD_NEWS_ENGINE_MQH
#define GOLD_NEWS_ENGINE_MQH

#include "NewsProvider.mqh"
#include "NewsFilter.mqh"
#include "NewsLockManager.mqh"

class CNewsEngine
{
private:

   CNewsProvider     m_provider;
   CNewsFilter       m_filter;
   CNewsLockManager  m_lock;

   NewsEvent         m_current;

   int      m_score;

   string   m_state;

   string   m_impact;

   string   m_currency;

   string   m_event;

   datetime m_nextTime;

   int      m_countdown;

   int      m_beforeLock;

   int      m_afterLock;

   bool     m_tradeAllowed;

   bool     m_filterEnabled;

public:

   CNewsEngine()
   {
      Reset();
   }

   //-------------------------------------------------------

   void Reset()
   {
      m_provider.Reset();

      m_filter.Reset();

      m_lock.SetBeforeMinutes(30);

      m_lock.SetAfterMinutes(15);

      m_current.Reset();

      m_score=0;

      m_state="NO NEWS";

      m_impact="-";

      m_currency="-";

      m_event="-";

      m_nextTime=0;

      m_countdown=0;

      m_beforeLock=30;

      m_afterLock=15;

      m_tradeAllowed=true;

      m_filterEnabled=true;
   }
   
      //-------------------------------------------------------

   void Update()
   {
      m_provider.Refresh();

      if(!m_provider.HasNews())
      {
         m_current.Reset();

         m_state="NO NEWS";

         m_impact="-";

         m_currency="-";

         m_event="-";

         m_nextTime=0;

         m_countdown=-1;

         m_tradeAllowed=true;

         m_score=0;

         return;
      }

      //----------------------------------------------------

      m_current = m_provider.NextNews();

      m_nextTime = m_current.Time;

      m_currency = m_current.Currency;

      m_event = m_current.Title;

      m_countdown = m_lock.MinutesToNews(m_current);

      m_beforeLock = m_lock.BeforeMinutes();

      m_afterLock = m_lock.AfterMinutes();

      m_filterEnabled = m_filter.Enabled();

      m_tradeAllowed = m_filter.TradingAllowed(m_current);

      //----------------------------------------------------

      switch(m_current.Impact)
      {
         case NEWS_HIGH:

            m_impact="HIGH";

            m_score=100;

            break;

         case NEWS_MEDIUM:

            m_impact="MEDIUM";

            m_score=60;

            break;

         default:

            m_impact="LOW";

            m_score=20;

            break;
      }

      //----------------------------------------------------

      if(m_lock.Locked(m_current))
      {
         m_state="LOCK";
      }
      else
      {
         m_state="NORMAL";
      }
   }
   
      //-------------------------------------------------------
   // GETTERS
   //-------------------------------------------------------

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

   datetime NextTime() const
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

   //-------------------------------------------------------
   // دسترسی به Provider
   //-------------------------------------------------------


   //-------------------------------------------------------
   // نزدیک‌ترین خبر
   //-------------------------------------------------------

   NewsEvent CurrentNews() const
   {
      return m_current;
   }

   //-------------------------------------------------------
   // آیا خبر HIGH وجود دارد؟
   //-------------------------------------------------------

   bool HasHighImpactNews() const
   {
      return (m_provider.HighImpactCount() > 0);
   }

   //-------------------------------------------------------

};

#endif