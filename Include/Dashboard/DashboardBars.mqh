//#ifndef GOLD_DASHBOARD_BARS_MQH
//#define GOLD_DASHBOARD_BARS_MQH
//
//#include "DashboardTheme.mqh"
//
//#include "DashboardData.mqh"
//
//extern CDashboardData DashboardData;
//
//class CDashboardBars
//{
//public:
//
//void Create()
//{
//CreateBar("BAR_SCORE",25,135,300,16);
//CreateBar("BAR_CONF",25,165,300,16);
//
//CreateText("TXT_SCORE",25,119,"AI SCORE");
//CreateText("TXT_CONF",25,149,"CONFIDENCE");
//}
//
//void UpdateScore(int score)
//{
//   if(score<0) score=0;
//   if(score>100) score=100;
//
//   Resize("BAR_SCORE_FILL",score);
//
//   color clr=CLR_BAR_RED;
//
//   if(score>=80)
//      clr=clrLime;
//
//   else if(score>=60)
//      clr=clrGreenYellow;
//
//   else if(score>=40)
//      clr=clrGold;
//
//   else if(score>=20)
//      clr=clrOrange;
//
//   else
//      clr=clrTomato;
//
//   ObjectSetInteger(
//      0,
//      "BAR_SCORE_FILL",
//      OBJPROP_BGCOLOR,
//      clr
//   );
//
//   ObjectSetInteger(
//      0,
//      "BAR_SCORE_FILL",
//      OBJPROP_BORDER_COLOR,
//      clr
//   );
//
//   ObjectSetString(
//      0,
//      "TXT_SCORE",
//      OBJPROP_TEXT,
//      "AI SCORE : "+IntegerToString(score)
//   );
//}
//
//void UpdateConfidence(int confidence)
//{
//   if(confidence<0) confidence=0;
//   if(confidence>100) confidence=100;
//
//   Resize("BAR_CONF_FILL",confidence);
//
//   color clr=CLR_BAR_RED;
//
//   if(confidence>=80)
//      clr=clrLime;
//
//   else if(confidence>=60)
//      clr=clrGreenYellow;
//
//   else if(confidence>=40)
//      clr=clrGold;
//
//   else if(confidence>=20)
//      clr=clrOrange;
//
//   else
//      clr=clrTomato;
//
//   ObjectSetInteger(
//      0,
//      "BAR_CONF_FILL",
//      OBJPROP_BGCOLOR,
//      clr
//   );
//
//   ObjectSetInteger(
//      0,
//      "BAR_CONF_FILL",
//      OBJPROP_BORDER_COLOR,
//      clr
//   );
//
//   ObjectSetString(
//      0,
//      "TXT_CONF",
//      OBJPROP_TEXT,
//      "CONFIDENCE : "+IntegerToString(confidence)+"%"
//   );
//}
//
//void Update()
//{
//   UpdateScore(
//      DashboardData.Confidence.Score()
//   );
//
//   UpdateConfidence(
//      DashboardData.Confidence.Confidence()
//   );
//}
//
//private:
//
//void CreateBar(string name,int x,int y,int width,int height)
//{
//   ObjectDelete(0,name);
//   ObjectDelete(0,name+"_FILL");
//
//   ObjectCreate(0,name,OBJ_RECTANGLE_LABEL,0,0,0);
//
//   ObjectSetInteger(0,name,OBJPROP_CORNER,CORNER_LEFT_UPPER);
//   ObjectSetInteger(0,name,OBJPROP_XDISTANCE,x);
//   ObjectSetInteger(0,name,OBJPROP_YDISTANCE,y);
//   ObjectSetInteger(0,name,OBJPROP_XSIZE,width);
//   ObjectSetInteger(0,name,OBJPROP_YSIZE,height);
//   ObjectSetInteger(0,name,OBJPROP_BGCOLOR,CLR_BAR_BG);
//   ObjectSetInteger(0,name,OBJPROP_BORDER_COLOR,CLR_BORDER);
//   ObjectSetInteger(0,name,OBJPROP_BACK,false);
//   ObjectSetInteger(0,name,OBJPROP_SELECTABLE,false);
//   ObjectSetInteger(0,name,OBJPROP_BACK,false);
//   ObjectSetInteger(0,name,OBJPROP_SELECTABLE,false);
//
//   ObjectCreate(0,name+"_FILL",OBJ_RECTANGLE_LABEL,0,0,0);
//
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_CORNER,CORNER_LEFT_UPPER);
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_XDISTANCE,x);
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_YDISTANCE,y);
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_XSIZE,1);
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_YSIZE,height);
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_BGCOLOR,CLR_BAR_GREEN);
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_BORDER_COLOR,CLR_BAR_GREEN);
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_BACK,false);
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_SELECTABLE,false);
//   
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_BACK,false);
//   ObjectSetInteger(0,name+"_FILL",OBJPROP_SELECTABLE,false);
//}
//
//void Resize(string obj,int percent)
//{
//   int width=(300*percent)/100;
//   ObjectSetInteger(0,obj,OBJPROP_XSIZE,width);
//}
//
//void CreateText(string name,int x,int y,string text)
//{
//   ObjectDelete(0,name);
//
//   ObjectCreate(0,name,OBJ_LABEL,0,0,0);
//
//   ObjectSetInteger(0,name,OBJPROP_CORNER,CORNER_LEFT_UPPER);
//   ObjectSetInteger(0,name,OBJPROP_XDISTANCE,x);
//   ObjectSetInteger(0,name,OBJPROP_YDISTANCE,y);
//   ObjectSetInteger(0,name,OBJPROP_COLOR,CLR_TEXT);
//   ObjectSetInteger(0,name,OBJPROP_FONTSIZE,10);
//   ObjectSetInteger(0,name,OBJPROP_BACK,false);
//   ObjectSetInteger(0,name,OBJPROP_SELECTABLE,false);
//
//   ObjectSetString(0,name,OBJPROP_FONT,"Segoe UI");
//   ObjectSetString(0,name,OBJPROP_TEXT,text);
//}
//
//};
//
//#endif