#ifndef GOLD_NEWS_EVENT_MQH
#define GOLD_NEWS_EVENT_MQH

enum ENUM_NEWS_IMPACT
{
   NEWS_LOW=0,
   NEWS_MEDIUM,
   NEWS_HIGH
};

struct NewsEvent
{
   datetime Time;

   string Currency;

   string Title;

   ENUM_NEWS_IMPACT Impact;

   bool Valid;

   void Reset()
   {
      Time=0;
      Currency="";
      Title="";
      Impact=NEWS_LOW;
      Valid=false;
   }
   
};

#endif