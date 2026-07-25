#ifndef GOLD_DASHBOARD_WIDGETS_MQH
#define GOLD_DASHBOARD_WIDGETS_MQH

#include "DashboardTheme.mqh"
#define DASH_PREFIX "GAI_"

void CreateTitle(
string id,
int x,
int y,
string text)
{
ObjectCreate(0,DASH_PREFIX+id,OBJ_LABEL,0,0,0);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YDISTANCE,y);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_COLOR,CLR_TITLE);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_FONTSIZE,11);
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_FONT,"Segoe UI Bold");
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_TEXT,text);
}

void CreateLabel(
string id,
int x,
int y,
string text)
{
ObjectCreate(0,DASH_PREFIX+id,OBJ_LABEL,0,0,0);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YDISTANCE,y);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_COLOR,CLR_LABEL);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_FONTSIZE,9);
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_FONT,"Segoe UI");
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_TEXT,text);
}

void CreateValue(
string id,
int x,
int y,
string text)
{
ObjectCreate(0,DASH_PREFIX+id,OBJ_LABEL,0,0,0);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YDISTANCE,y);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_COLOR,CLR_VALUE);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_FONTSIZE,9);
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_FONT,"Consolas");
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_TEXT,text);
}

void CreateStatus(
string id,
int x,
int y,
string text,
color clr)
{
ObjectCreate(0,DASH_PREFIX+id,OBJ_LABEL,0,0,0);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YDISTANCE,y);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_COLOR,clr);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_FONTSIZE,9);
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_FONT,"Segoe UI Bold");
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_TEXT,text);
}

void CreateLamp(
string id,
int x,
int y,
color clr)
{
ObjectCreate(0,DASH_PREFIX+id,OBJ_LABEL,0,0,0);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YDISTANCE,y);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_COLOR,clr);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_FONTSIZE,12);
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_FONT,"Segoe UI Symbol");
ObjectSetString(0,DASH_PREFIX+id,OBJPROP_TEXT,"●");
}

void CreateSeparator(
string id,
int x,
int y,
int w)
{
ObjectCreate(0,DASH_PREFIX+id,OBJ_RECTANGLE_LABEL,0,0,0);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YDISTANCE,y);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XSIZE,w);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YSIZE,1);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_BGCOLOR,CLR_BORDER);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_BORDER_TYPE,BORDER_FLAT);
}

void CreateProgressBar(
string id,
int x,
int y,
int w)
{
ObjectCreate(0,DASH_PREFIX+id,OBJ_RECTANGLE_LABEL,0,0,0);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YDISTANCE,y);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XSIZE,w);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YSIZE,8);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_BGCOLOR,CLR_BORDER);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_BORDER_TYPE,BORDER_FLAT);
}

void CreateGauge(
string id,
int x,
int y,
int w)
{
CreateProgressBar(id+"_BG",x,y,w);

ObjectCreate(0,DASH_PREFIX+id,OBJ_RECTANGLE_LABEL,0,0,0);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YDISTANCE,y);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_XSIZE,1);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_YSIZE,8);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_BGCOLOR,CLR_GOOD);
ObjectSetInteger(0,DASH_PREFIX+id,OBJPROP_BORDER_TYPE,BORDER_FLAT);
}

void UpdateGauge(
string id,
double percent,
int width)
{
if(percent<0)
percent=0;

if(percent>100)
percent=100;

ObjectSetInteger(
0,
DASH_PREFIX+id,
OBJPROP_XSIZE,
(int)(width*percent/100.0)
);
}

void UpdateValue(
string id,
string value)
{
ObjectSetString(
0,
DASH_PREFIX+id,
OBJPROP_TEXT,
value
);
}

void UpdateStatus(
string id,
string value,
color clr)
{
ObjectSetString(
0,
DASH_PREFIX+id,
OBJPROP_TEXT,
value
);

ObjectSetInteger(
0,
DASH_PREFIX+id,
OBJPROP_COLOR,
clr
);
}

void UpdateLamp(
string id,
color clr)
{
ObjectSetInteger(
0,
DASH_PREFIX+id,
OBJPROP_COLOR,
clr
);
}

#endif