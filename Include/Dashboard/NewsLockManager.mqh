#ifndef GOLD_NEWS_LOCK_MANAGER_MQH
#define GOLD_NEWS_LOCK_MANAGER_MQH

#include "NewsEvent.mqh"

class CNewsLockManager
{
private:

   int m_beforeMinutes;

   int m_afterMinutes;

public:

   CNewsLockManager()
   {
      m_beforeMinutes=30;
      m_afterMinutes=15;
   }

   //--------------------------------------------

   void SetBeforeMinutes(int v)
   {
      m_beforeMinutes=v;
   }

   void SetAfterMinutes(int v)
   {
      m_afterMinutes=v;
   }

   //--------------------------------------------

   int BeforeMinutes() const
   {
      return m_beforeMinutes;
   }

   int AfterMinutes() const
   {
      return m_afterMinutes;
   }

   //--------------------------------------------

   bool Locked(const NewsEvent &news) const
   {
      if(!news.Valid)
         return false;

      datetime now=TimeCurrent();

      datetime startLock=
         news.Time-
         m_beforeMinutes*60;

      datetime endLock=
         news.Time+
         m_afterMinutes*60;

      return (now>=startLock && now<=endLock);
   }

   //--------------------------------------------

   int MinutesToNews(const NewsEvent &news) const
   {
      if(!news.Valid)
         return -1;

      return (int)((news.Time-TimeCurrent())/60);
   }

};

#endif