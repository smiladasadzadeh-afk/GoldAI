#ifndef GOLD_DASHBOARD_NEWS_UI_MQH
#define GOLD_DASHBOARD_NEWS_UI_MQH

#include "DashboardLayout.mqh"
#include "DashboardWidgets.mqh"
#include "DashboardData.mqh"

extern CDashboardData DashboardData;

class CDashboardNewsUI
{
public:

   //--------------------------------------------------

   void Create()
   {
      int x = COL2;
      int y = ROW3;

      CreateTitle("NEWS_TITLE",x,y,"NEWS");

      y+=22;

      CreateLabel("NEWS_L1",x,y,"Status");
      CreateValue("NEWS_V1",x+110,y,"NO NEWS");

      y+=18;

      CreateLabel("NEWS_L2",x,y,"Impact");
      CreateValue("NEWS_V2",x+110,y,"-");

      y+=18;

      CreateLabel("NEWS_L3",x,y,"Currency");
      CreateValue("NEWS_V3",x+110,y,"-");

      y+=18;

      CreateLabel("NEWS_L4",x,y,"Event");
      CreateValue("NEWS_V4",x+110,y,"-");

      y+=18;

CreateLabel("NEWS_L5",x,y,"Time");
CreateValue("NEWS_V5",x+110,y,"--:--");

y+=18;

CreateLabel("NEWS_L5B",x,y,"Countdown");
CreateValue("NEWS_V5B",x+110,y,"--");


      y+=18;

      CreateLabel("NEWS_L6",x,y,"Freeze");
      CreateValue("NEWS_V6",x+110,y,"30m");

      y+=18;

      CreateLabel("NEWS_L7",x,y,"Resume");
      CreateValue("NEWS_V7",x+110,y,"15m");

      y+=18;

CreateLabel("NEWS_L8",x,y,"Trading");
CreateValue("NEWS_V8",x+110,y,"ALLOW");

y+=18;

CreateLabel("NEWS_L9",x,y,"Filter");
CreateValue("NEWS_V9",x+110,y,"ON");

y+=18;

CreateLabel("NEWS_L10",x,y,"Score");
CreateValue("NEWS_V10",x+110,y,"0");

y+=18;

CreateLabel("NEWS_L11",x,y,"Risk");
CreateValue("NEWS_V11",x+110,y,"LOW");

   }
      //--------------------------------------------------

   void Update()
   {
      UpdateValue(
         "NEWS_V1",
         DashboardData.News.State()
      );

      UpdateValue(
         "NEWS_V2",
         DashboardData.News.Impact()
      );

      UpdateValue(
         "NEWS_V3",
         DashboardData.News.Currency()
      );

      UpdateValue(
         "NEWS_V4",
         DashboardData.News.Event()
      );

      //------------------------------------------------

//------------------------------------------------
// Time
//------------------------------------------------

UpdateValue(
   "NEWS_V5",
   DashboardData.News.Time()
);

//------------------------------------------------
// Countdown
//------------------------------------------------

if(DashboardData.News.Countdown()<0)
{
   UpdateValue(
      "NEWS_V5B",
      "--"
   );
}
else
{
   UpdateValue(
      "NEWS_V5B",
      IntegerToString(
         DashboardData.News.Countdown()
      )+" m"
   );
}


      //------------------------------------------------

      UpdateValue(
         "NEWS_V6",
         IntegerToString(
            DashboardData.News.BeforeLock()
         )+" m"
      );

      UpdateValue(
         "NEWS_V7",
         IntegerToString(
            DashboardData.News.AfterLock()
         )+" m"
      );

      //------------------------------------------------

//------------------------------------------------
// Trading
//------------------------------------------------

UpdateValue(
   "NEWS_V8",
   DashboardData.News.TradeAllowed()
   ? "ALLOW"
   : "BLOCK"
);

//------------------------------------------------
// Filter
//------------------------------------------------

UpdateValue(
   "NEWS_V9",
   DashboardData.News.FilterEnabled()
   ? "ON"
   : "OFF"
);

//------------------------------------------------
// Score
//------------------------------------------------

UpdateValue(
   "NEWS_V10",
   IntegerToString(
      DashboardData.News.Score()
   )
);

//------------------------------------------------
// Risk
//------------------------------------------------

if(DashboardData.News.Score()>=100)
{
   UpdateValue("NEWS_V11","HIGH");
}
else
if(DashboardData.News.Score()>=60)
{
   UpdateValue("NEWS_V11","MEDIUM");
}
else
{
   UpdateValue("NEWS_V11","LOW");
}
   }
   
      //--------------------------------------------------
   // رنگ وضعیت خبر
   //--------------------------------------------------

   color StatusColor() const
   {
      if(DashboardData.News.State()=="LOCK")
         return clrRed;

      if(DashboardData.News.State()=="NORMAL")
         return clrLime;

      return clrSilver;
   }

   //--------------------------------------------------
   // رنگ شدت خبر
   //--------------------------------------------------

   color ImpactColor() const
   {
      if(DashboardData.News.Impact()=="HIGH")
         return clrRed;

      if(DashboardData.News.Impact()=="MEDIUM")
         return clrOrange;

      return clrLime;
   }

};

#endif
