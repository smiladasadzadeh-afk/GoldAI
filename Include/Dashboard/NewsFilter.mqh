#ifndef GOLD_NEWS_FILTER_MQH
#define GOLD_NEWS_FILTER_MQH

#include "NewsEvent.mqh"

class CNewsFilter
{
private:

   bool m_enabled;

   bool m_allowLow;
   bool m_allowMedium;
   bool m_allowHigh;
   



public:

   bool IsGoldCriticalEvent(const NewsEvent &news) const
{
   string t = news.Title;

   StringToUpper(t);

   if(StringFind(t,"NFP")>=0) return true;
   if(StringFind(t,"NON FARM")>=0) return true;
   if(StringFind(t,"FOMC")>=0) return true;
   if(StringFind(t,"POWELL")>=0) return true;
   if(StringFind(t,"INTEREST RATE")>=0) return true;
   if(StringFind(t,"RATE DECISION")>=0) return true;
   if(StringFind(t,"CPI")>=0) return true;
   if(StringFind(t,"CORE CPI")>=0) return true;
   if(StringFind(t,"PPI")>=0) return true;
   if(StringFind(t,"GDP")>=0) return true;
   if(StringFind(t,"PCE")>=0) return true;
   if(StringFind(t,"CORE PCE")>=0) return true;
   if(StringFind(t,"RETAIL SALES")>=0) return true;
   if(StringFind(t,"UNEMPLOYMENT")>=0) return true;
   if(StringFind(t,"AVERAGE HOURLY")>=0) return true;
   if(StringFind(t,"ADP")>=0) return true;
   if(StringFind(t,"ISM")>=0) return true;
   if(StringFind(t,"JOLTS")>=0) return true;

   return false;
}


   CNewsFilter()
   {
      Reset();
   }

   //------------------------------------------------

   void Reset()
   {
      m_enabled=true;

      m_allowLow=true;
      m_allowMedium=false;
      m_allowHigh=false;
   }

   //------------------------------------------------

   void Enable(bool v)
   {
      m_enabled=v;
   }

   bool Enabled() const
   {
      return m_enabled;
   }

   //------------------------------------------------

   void AllowLow(bool v)
   {
      m_allowLow=v;
   }

   void AllowMedium(bool v)
   {
      m_allowMedium=v;
   }

   void AllowHigh(bool v)
   {
      m_allowHigh=v;
   }

   //------------------------------------------------

   bool TradingAllowed(const NewsEvent &news) const
   {
      if(!m_enabled)
         return true;

      if(!news.Valid)
         return true;

      switch(news.Impact)
      {
         case NEWS_LOW:
            return m_allowLow;

         case NEWS_MEDIUM:
            return m_allowMedium;

         case NEWS_HIGH:
            return m_allowHigh;
      }

      return true;
   }

};

#endif