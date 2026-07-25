#ifndef GOLD_DASHBOARD_MQH
#define GOLD_DASHBOARD_MQH

class CDashboard
{
private:

string PREFIX;

string PANEL;

string TITLE;

string TEXT;

int PanelX;
int PanelY;
int PanelWidth;
int PanelHeight;

color BackgroundColor;
color BorderColor;
color TextColor;
color BuyColor;
color SellColor;
color WarningColor;
color TitleColor;

void CreatePanel()
{
   if(ObjectFind(0,PANEL)>=0)
      return;

   ObjectCreate(0,PANEL,OBJ_RECTANGLE_LABEL,0,0,0);

   ObjectSetInteger(0,PANEL,OBJPROP_XDISTANCE,PanelX);
   ObjectSetInteger(0,PANEL,OBJPROP_YDISTANCE,PanelY);

   ObjectSetInteger(0,PANEL,OBJPROP_XSIZE,PanelWidth);
   ObjectSetInteger(0,PANEL,OBJPROP_YSIZE,PanelHeight);

   ObjectSetInteger(0,PANEL,OBJPROP_BGCOLOR,BackgroundColor);

   ObjectSetInteger(0,PANEL,OBJPROP_COLOR,BorderColor);

   ObjectSetInteger(0,PANEL,OBJPROP_BORDER_TYPE,BORDER_FLAT);

   ObjectSetInteger(0,PANEL,OBJPROP_BACK,false);

   ObjectSetInteger(0,PANEL,OBJPROP_SELECTABLE,false);

   ObjectSetInteger(0,PANEL,OBJPROP_HIDDEN,true);
}

void CreateLabel()
{
   if(ObjectFind(0,TITLE)>=0)
      return;

   ObjectCreate(0,TITLE,OBJ_LABEL,0,0,0);

   ObjectSetInteger(0,TITLE,OBJPROP_XDISTANCE,PanelX+15);

   ObjectSetInteger(0,TITLE,OBJPROP_YDISTANCE,PanelY+10);

   ObjectSetInteger(0,TITLE,OBJPROP_FONTSIZE,14);

   ObjectSetInteger(0,TITLE,OBJPROP_COLOR,TitleColor);

   ObjectSetString(0,TITLE,OBJPROP_FONT,"Segoe UI Bold");

   ObjectSetString(
      0,
      TITLE,
      OBJPROP_TEXT,
      "GoldAI Professional Dashboard"
   );

   ObjectCreate(0,TEXT,OBJ_LABEL,0,0,0);

   ObjectSetInteger(0,TEXT,OBJPROP_XDISTANCE,PanelX+15);

   ObjectSetInteger(0,TEXT,OBJPROP_YDISTANCE,PanelY+40);

   ObjectSetInteger(0,TEXT,OBJPROP_FONTSIZE,10);

   ObjectSetInteger(0,TEXT,OBJPROP_COLOR,TextColor);

   ObjectSetString(0,TEXT,OBJPROP_FONT,"Consolas");

   ObjectSetString(0,TEXT,OBJPROP_TEXT,"Loading...");
}

public:

CDashboard()
{
   PREFIX="GoldAI_";

   PANEL=PREFIX+"Panel";

   TITLE=PREFIX+"Title";

   TEXT=PREFIX+"Text";

   PanelX=10;

   PanelY=20;

   PanelWidth=340;

   PanelHeight=520;

   BackgroundColor=(color)0x202020;

   BorderColor=clrDimGray;

   TextColor=clrWhite;

   BuyColor=clrLime;

   SellColor=clrTomato;

   WarningColor=clrGold;

   TitleColor=clrDeepSkyBlue;

   CreatePanel();

   CreateLabel();
}