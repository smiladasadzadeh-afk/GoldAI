#ifndef GOLD_DASHBOARD_STATUS_MQH
#define GOLD_DASHBOARD_STATUS_MQH

#include "DashboardTheme.mqh"

class CDashboardStatus
{

public:

void Create()
{

int y=220;

CreateRow("TREND","Trend",20,y);
CreateRow("BOS","BOS",110,y);
CreateRow("CHOCH","CHoCH",200,y);
CreateRow("LIQ","Liquidity",290,y);

y+=40;

CreateRow("OB","OB",20,y);
CreateRow("FVG","FVG",110,y);
CreateRow("FVDL","FVDL",200,y);
CreateRow("SEQ","Sequence",290,y);

y+=40;

CreateRow("MANIP","Manip",20,y);
CreateRow("EXP","Expand",110,y);
CreateRow("NEWS","News",200,y);
CreateRow("ATR","ATR",290,y);

y+=40;

CreateRow("SESSION","Session",20,y);
CreateRow("KZ","KillZone",110,y);
CreateRow("PRICE","Price",200,y);
CreateRow("SPREAD","Spread",290,y);

}

void Update(
string id,
bool state
)
{

ObjectSetInteger(
0,
"VALUE_"+id,
OBJPROP_COLOR,
state ? clrLime : clrTomato
);

ObjectSetString(
0,
"VALUE_"+id,
OBJPROP_TEXT,
state ? "YES" : "NO"
);

}

void UpdateText(
string id,
string value
)
{

color clr=clrWhite;

if(value=="YES")
clr=clrLime;

else
if(value=="BUY")
clr=clrLime;

else
if(value=="STRONG BUY")
clr=clrLime;

else
if(value=="VALID")
clr=clrLime;

else
if(value=="GOOD")
clr=clrLime;

else
if(value=="NO")
clr=clrTomato;

else
if(value=="BAD")
clr=clrTomato;

else
if(value=="NONE")
clr=clrTomato;

else
if(value=="SELL")
clr=clrTomato;

else
if(value=="STRONG SELL")
clr=clrTomato;

else
if(value=="LOW")
clr=clrDeepSkyBlue;

else
if(value=="NORMAL")
clr=clrGold;

ObjectSetInteger(
0,
"VALUE_"+id,
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"VALUE_"+id,
OBJPROP_TEXT,
value
);

}

void SetSession(string value)
{

ObjectSetInteger(
0,
"VALUE_SESSION",
OBJPROP_COLOR,
clrDeepSkyBlue
);

ObjectSetString(
0,
"VALUE_SESSION",
OBJPROP_TEXT,
value
);

}

void SetKillZone(string value)
{

ObjectSetInteger(
0,
"VALUE_KZ",
OBJPROP_COLOR,
clrGold
);

ObjectSetString(
0,
"VALUE_KZ",
OBJPROP_TEXT,
value
);

}

void SetPrice(double price)
{

ObjectSetInteger(
0,
"VALUE_PRICE",
OBJPROP_COLOR,
clrWhite
);

ObjectSetString(
0,
"VALUE_PRICE",
OBJPROP_TEXT,
DoubleToString(price,_Digits)
);

}

void SetSpread(double spread)
{

color clr=clrLime;

if(spread>20)
clr=clrTomato;

else
if(spread>10)
clr=clrGold;

ObjectSetInteger(
0,
"VALUE_SPREAD",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"VALUE_SPREAD",
OBJPROP_TEXT,
DoubleToString(spread,1)
);

}



void SetTrend(string trend)
{

color clr=clrSilver;

if(trend=="BULLISH")
clr=clrLime;

else
if(trend=="BEARISH")
clr=clrTomato;

else
if(trend=="RANGE")
clr=clrGold;

ObjectSetInteger(
0,
"VALUE_TREND",
OBJPROP_COLOR,
clr
);

string txt="UNKNOWN";

if(trend=="BULLISH")
txt="STRONG BUY";

else
if(trend=="BEARISH")
txt="STRONG SELL";

else
if(trend=="RANGE")
txt="SIDEWAYS";

ObjectSetString(
0,
"VALUE_TREND",
OBJPROP_TEXT,
txt
);

}

void SetATR(int score)
{

string txt;
color clr;

if(score<=10)
{
   txt="DEAD";
   clr=clrSlateGray;
}
else
if(score<=25)
{
   txt="CALM";
   clr=clrDeepSkyBlue;
}
else
if(score<=40)
{
   txt="HEALTHY";
   clr=clrLime;
}
else
if(score<=55)
{
   txt="NORMAL";
   clr=clrGold;
}
else
if(score<=70)
{
   txt="ACTIVE";
   clr=clrOrange;
}
else
if(score<=90)
{
   txt="HIGH";
   clr=clrTomato;
}
else
{
   txt="NEWS";
   clr=clrMagenta;
}

ObjectSetInteger(
0,
"VALUE_ATR",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"VALUE_ATR",
OBJPROP_TEXT,
txt
);

}





private:

void CreateRow(
string id,
string title,
int x,
int y
)
{

CreateLabel(
"TITLE_"+id,
x,
y,
title
);

CreateValue(
"VALUE_"+id,
x,
y+16,
"-"
);

}

//void CreateLamp(
//string name,
//int x,
//int y,
//color clr
//)
//{
//
//ObjectCreate(
//0,
//name,
//OBJ_RECTANGLE_LABEL,
//0,
//0,
//0);
//
//ObjectSetInteger(
//0,
//name,
//OBJPROP_XDISTANCE,
//x);
//
//ObjectSetInteger(
//0,
//name,
//OBJPROP_YDISTANCE,
//y);
//
//ObjectSetInteger(
//0,
//name,
//OBJPROP_XSIZE,
//10);
//
//ObjectSetInteger(
//0,
//name,
//OBJPROP_YSIZE,
//10);
//
//ObjectSetInteger(
//0,
//name,
//OBJPROP_BGCOLOR,
//clr);
//
//ObjectSetInteger(
//0,
//name,
//OBJPROP_BORDER_COLOR,
//clrWhite);
//
//ObjectSetInteger(
//0,
//name,
//OBJPROP_SELECTABLE,
//false);
//
//ObjectSetInteger(
//0,
//name,
//OBJPROP_BACK,
//false);
//
//}

void CreateLabel(
string name,
int x,
int y,
string txt
)
{

ObjectCreate(
0,
name,
OBJ_LABEL,
0,
0,
0);

ObjectSetInteger(
0,
name,
OBJPROP_XDISTANCE,
x);

ObjectSetInteger(
0,
name,
OBJPROP_YDISTANCE,
y);

ObjectSetInteger(
0,
name,
OBJPROP_COLOR,
CLR_TEXT);

ObjectSetInteger(
0,
name,
OBJPROP_FONTSIZE,
10);

ObjectSetString(
0,
name,
OBJPROP_FONT,
"Segoe UI");

ObjectSetString(
0,
name,
OBJPROP_TEXT,
txt);

ObjectSetInteger(
0,
name,
OBJPROP_SELECTABLE,
false);

}

void CreateValue(
string name,
int x,
int y,
string txt
)
{

ObjectCreate(
0,
name,
OBJ_LABEL,
0,
0,
0);

ObjectSetInteger(
0,
name,
OBJPROP_XDISTANCE,
x);

ObjectSetInteger(
0,
name,
OBJPROP_YDISTANCE,
y);

ObjectSetInteger(
0,
name,
OBJPROP_COLOR,
CLR_VALUE);

ObjectSetInteger(
0,
name,
OBJPROP_FONTSIZE,
10);

ObjectSetString(
0,
name,
OBJPROP_FONT,
"Segoe UI Semibold");

ObjectSetString(
0,
name,
OBJPROP_TEXT,
txt);

ObjectSetInteger(
0,
name,
OBJPROP_SELECTABLE,
false);

}

};

#endif