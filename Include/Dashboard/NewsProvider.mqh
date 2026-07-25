#ifndef GOLD_NEWS_PROVIDER_MQH
#define GOLD_NEWS_PROVIDER_MQH

#include "NewsEvent.mqh"

#define MAX_NEWS_EVENTS 64

class CNewsProvider
{
private:

   NewsEvent m_news[MAX_NEWS_EVENTS];

   int m_count;

public:

   CNewsProvider()
   {
      Reset();
   }

   //---------------------------------------------------------

   void Reset()
   {
      m_count=0;

      for(int i=0;i<MAX_NEWS_EVENTS;i++)
         m_news[i].Reset();
   }

   //---------------------------------------------------------

   int Count() const
   {
      return m_count;
   }

   //---------------------------------------------------------

   bool Empty() const
   {
      return (m_count==0);
   }

   //---------------------------------------------------------

   bool HasNews() const
   {
      return (m_count>0);
   }

   //---------------------------------------------------------

   NewsEvent Get(const int index) const
   {
      NewsEvent e;

      e.Reset();

      if(index<0)
         return e;

      if(index>=m_count)
         return e;

      return m_news[index];
   }

   //---------------------------------------------------------

   NewsEvent NextNews() const
   {
      return Get(0);
   }

   //---------------------------------------------------------

   void Add(const NewsEvent &news)
   {
      if(m_count>=MAX_NEWS_EVENTS)
         return;

      m_news[m_count]=news;

      m_count++;
   }

   //---------------------------------------------------------

   void Clear()
   {
      Reset();
   }

   //---------------------------------------------------------

   void Sort()
   {
      if(m_count<2)
         return;

      for(int i=0;i<m_count-1;i++)
      {
         for(int j=i+1;j<m_count;j++)
         {
            if(m_news[j].Time<m_news[i].Time)
            {
               NewsEvent tmp=m_news[i];

               m_news[i]=m_news[j];

               m_news[j]=tmp;
            }
         }
      }
   }

   //---------------------------------------------------------

   void RemoveExpired()
   {
      if(m_count==0)
         return;

      datetime now=TimeCurrent();

      int write=0;

      for(int read=0;read<m_count;read++)
      {
         if(m_news[read].Time>=now)
         {
            if(write!=read)
               m_news[write]=m_news[read];

            write++;
         }
      }

      for(int i=write;i<MAX_NEWS_EVENTS;i++)
         m_news[i].Reset();

      m_count=write;
   }

   //---------------------------------------------------------

   void Update()
   {
      Reset();
      
            //----------------------------------------------------------
      // دریافت اخبار از Economic Calendar
      //----------------------------------------------------------

      MqlCalendarValue values[];

     datetime from = TimeCurrent();

      datetime to   = from + 7 * 24 * 60 * 60;

      int total = CalendarValueHistory(
                     values,
                     from,
                     to
                  );

      if(total<=0)
         return;

      //----------------------------------------------------------

      for(int i=0;i<total;i++)
      {
         MqlCalendarEvent event;

         if(!CalendarEventById(values[i].event_id,event))
            continue;

         NewsEvent news;

         news.Reset();

         news.Valid=true;

         news.Time=values[i].time;

         news.Title=event.name;

         //------------------------------------------------------
         // Build 5833
         // Currency از CalendarEvent در دسترس نیست.
         // فعلاً فقط اخبار آمریکا را استفاده می‌کنیم.
         //------------------------------------------------------

         news.Currency="USD";

         //------------------------------------------------------
         // Importance
         //------------------------------------------------------

         switch(event.importance)
         {
            case CALENDAR_IMPORTANCE_HIGH:

               news.Impact=NEWS_HIGH;

               break;

            case CALENDAR_IMPORTANCE_MODERATE:

               news.Impact=NEWS_MEDIUM;

               break;

            default:

               news.Impact=NEWS_LOW;

               break;
         }
         
                  //------------------------------------------------------
         // فقط اخبار مهم مرتبط با طلا
         //------------------------------------------------------

         string title = news.Title;
         StringToUpper(title);

         bool keep=false;

         if(news.Currency=="USD")
         {
            if(StringFind(title,"NFP")>=0)                    keep=true;
            if(StringFind(title,"NON FARM")>=0)               keep=true;
            if(StringFind(title,"PAYROLL")>=0)                keep=true;

            if(StringFind(title,"FOMC")>=0)                   keep=true;

            if(StringFind(title,"INTEREST RATE")>=0)          keep=true;
            if(StringFind(title,"FED")>=0)                    keep=true;

            if(StringFind(title,"CPI")>=0)                    keep=true;
            if(StringFind(title,"CORE CPI")>=0)               keep=true;

            if(StringFind(title,"PCE")>=0)                    keep=true;

            if(StringFind(title,"UNEMPLOYMENT")>=0)           keep=true;
            if(StringFind(title,"AVERAGE HOURLY")>=0)         keep=true;

            if(StringFind(title,"RETAIL SALES")>=0)           keep=true;

            if(StringFind(title,"ISM")>=0)                    keep=true;

            if(StringFind(title,"JOLTS")>=0)                  keep=true;
        }

         if(!keep)
            continue;

         //------------------------------------------------------
         // فقط اخبار آینده
         //------------------------------------------------------

         if(news.Time < TimeCurrent())
            continue;

         //------------------------------------------------------
         // ذخیره
         //------------------------------------------------------

         Add(news);
      }

      //------------------------------------------------------
      // مرتب سازی
      //------------------------------------------------------

      Sort();

      //------------------------------------------------------
      // حذف اخبار منقضی
      //------------------------------------------------------

      RemoveExpired();
   }
      //------------------------------------------------------
   // حذف خبرهای تکراری
   //------------------------------------------------------

   void RemoveDuplicates()
   {
      if(m_count<2)
         return;

      for(int i=0;i<m_count-1;i++)
      {
         for(int j=i+1;j<m_count;)
         {
            if(m_news[i].Time==m_news[j].Time &&
               m_news[i].Title==m_news[j].Title)
            {
               for(int k=j;k<m_count-1;k++)
                  m_news[k]=m_news[k+1];

               m_news[m_count-1].Reset();

               m_count--;
            }
            else
            {
               j++;
            }
         }
      }
   }

   //------------------------------------------------------
   // تعداد اخبار HIGH
   //------------------------------------------------------

   int HighImpactCount() const
   {
      int total=0;

      for(int i=0;i<m_count;i++)
      {
         if(m_news[i].Impact==NEWS_HIGH)
            total++;
      }

      return total;
   }

   //------------------------------------------------------
   // نزدیک‌ترین خبر HIGH
   //------------------------------------------------------

   NewsEvent NextHighImpactNews() const
   {
      NewsEvent e;
      e.Reset();

      for(int i=0;i<m_count;i++)
      {
         if(m_news[i].Impact==NEWS_HIGH)
            return m_news[i];
      }

      return e;
   }

   //------------------------------------------------------
   // بروزرسانی کامل
   //------------------------------------------------------

   void Refresh()
   {
      Update();

      RemoveDuplicates();

      RemoveExpired();

      Sort();
   }

};

#endif