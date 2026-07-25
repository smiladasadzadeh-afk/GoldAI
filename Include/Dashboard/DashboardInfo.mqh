#ifndef GOLD_DASHBOARD_INFO_MQH
#define GOLD_DASHBOARD_INFO_MQH

#include "DashboardTheme.mqh"

#include "DashboardLayout.mqh"


class CDashboardInfo
{

public:




void Create()
{
const int ROWH=38;

int y=405;

CreateCell("DECISION","Decision",COL1,y);
CreateCell("BUYPROB","Buy %",COL2,y);
CreateCell("SELLPROB","Sell %",COL3,y);
CreateCell("POSITIONS","Pos",COL4,y);

y+=ROWH;

CreateCell("LOT","Lot",COL1,y);
CreateCell("SL","SL",COL2,y);
CreateCell("TP","TP",COL3,y);
CreateCell("RISK","Risk",COL4,y);

y+=ROWH;

CreateCell("BALANCE","Balance",COL1,y);
CreateCell("EQUITY","Equity",COL2,y);
CreateCell("MARGIN","Margin",COL3,y);
CreateCell("FLOATING","Float",COL4,y);

y+=ROWH;

CreateCell("DAILY","Daily",COL1,y);
CreateCell("PF","PF",COL2,y);
CreateCell("DD","DD",COL3,y);
CreateCell("WINRATE","Win %",COL4,y);
}

void SetDecision(string value)
{

color clr=clrSilver;

if(value=="BUY")
clr=clrLime;

else
if(value=="SELL")
clr=clrTomato;

else
if(value=="WAIT")
clr=clrGold;

else
if(value=="SCAN")
clr=clrDeepSkyBlue;

ObjectSetInteger(
0,
"INFO_DECISION",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_DECISION",
OBJPROP_TEXT,
value
);

}

void SetSpread(double spread)
{

color clr=clrLime;

if(spread>25)
clr=clrGold;

if(spread>40)
clr=clrTomato;

ObjectSetInteger(
0,
"INFO_SPREAD",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_SPREAD",
OBJPROP_TEXT,
DoubleToString(spread,1)
);

}

void SetATR(double atr)
{

string txt;
color clr;

if(atr<2.0)
{
   txt="MARKET CALM";
   clr=clrDeepSkyBlue;
}
else
if(atr<5.0)
{
   txt="MARKET NORMAL";
   clr=clrLime;
}
else
if(atr<8.0)
{
   txt="MARKET VOLATILE";
   clr=clrGold;
}
else
{
   txt="MARKET EXTREME";
   clr=clrTomato;
}

ObjectSetInteger(
0,
"INFO_ATR",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_ATR",
OBJPROP_TEXT,
txt
);

}

void SetSession(string session)
{

color clr=clrSilver;

if(session=="ASIA")
clr=clrDeepSkyBlue;

else
if(session=="LONDON")
clr=clrGold;

else
if(session=="NEW YORK")
clr=clrTomato;

else
if(session=="OVERLAP")
clr=clrLime;

ObjectSetInteger(
0,
"INFO_SESSION",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_SESSION",
OBJPROP_TEXT,
session
);

}

void SetKillZone(string zone)
{

color clr=clrSilver;

if(zone=="ASIA")
clr=clrDeepSkyBlue;

else
if(zone=="LONDON OPEN")
clr=clrGold;

else
if(zone=="NEW YORK OPEN")
clr=clrTomato;

else
if(zone=="LONDON + NEW YORK")
clr=clrLime;

ObjectSetInteger(
0,
"INFO_KILLZONE",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_KILLZONE",
OBJPROP_TEXT,
zone
);

}

void SetBuyProbability(int value)
{

color clr=clrSilver;

if(value>=50)
clr=clrGold;

if(value>=70)
clr=clrLime;

ObjectSetInteger(
0,
"INFO_BUYPROB",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_BUYPROB",
OBJPROP_TEXT,
IntegerToString(value)+"%"
);

}

void SetSellProbability(int value)
{

color clr=clrSilver;

if(value>=50)
clr=clrGold;

if(value>=70)
clr=clrTomato;

ObjectSetInteger(
0,
"INFO_SELLPROB",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_SELLPROB",
OBJPROP_TEXT,
IntegerToString(value)+"%"
);

}

void SetFloating(double value)
{

color clr=clrSilver;

if(value>0)
clr=clrLime;

else
if(value<0)
clr=clrTomato;

ObjectSetInteger(
0,
"INFO_FLOATING",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_FLOATING",
OBJPROP_TEXT,
DoubleToString(value,2)
);

}

void SetDaily(double value)
{

color clr=clrSilver;

if(value>0)
clr=clrLime;

else
if(value<0)
clr=clrTomato;

ObjectSetInteger(
0,
"INFO_DAILY",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_DAILY",
OBJPROP_TEXT,
DoubleToString(value,2)
);

}

void SetWinRate(double value)
{

color clr=clrTomato;

if(value>=50)
clr=clrGold;

if(value>=70)
clr=clrLime;

ObjectSetInteger(
0,
"INFO_WINRATE",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_WINRATE",
OBJPROP_TEXT,
DoubleToString(value,1)+"%"
);

}


void SetProfitFactor(double value)
{

color clr=clrSilver;

if(value>=2.0)
clr=clrLime;

else
if(value>=1.3)
clr=clrGold;

else
if(value>0)
clr=clrTomato;

ObjectSetInteger(
0,
"INFO_PF",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_PF",
OBJPROP_TEXT,
DoubleToString(value,2)
);

}

void SetDrawdown(double value)
{

color clr=clrLime;

if(value>=5)
clr=clrGold;

if(value>=10)
clr=clrTomato;

ObjectSetInteger(
0,
"INFO_DD",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_DD",
OBJPROP_TEXT,
DoubleToString(value,1)+"%"
);

}

void SetPositions(int value)
{

color clr=clrSilver;

if(value>0)
clr=clrDeepSkyBlue;

ObjectSetInteger(
0,
"INFO_POSITIONS",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_POSITIONS",
OBJPROP_TEXT,
IntegerToString(value)
);

}

void SetSymbol(string symbol)
{

ObjectSetInteger(
0,
"INFO_SYMBOL",
OBJPROP_COLOR,
clrGold
);

ObjectSetString(
0,
"INFO_SYMBOL",
OBJPROP_TEXT,
symbol
);

}

void SetPrice(double price)
{

ObjectSetInteger(
0,
"INFO_PRICE",
OBJPROP_COLOR,
clrWhite
);

ObjectSetString(
0,
"INFO_PRICE",
OBJPROP_TEXT,
DoubleToString(price,_Digits)
);

}

void SetBalance(double value)
{

ObjectSetString(
0,
"INFO_BALANCE",
OBJPROP_TEXT,
DoubleToString(value,2)
);

ObjectSetInteger(
0,
"INFO_BALANCE",
OBJPROP_COLOR,
clrWhite
);

}

void SetEquity(double value)
{

color clr=clrWhite;

double bal=AccountInfoDouble(ACCOUNT_BALANCE);

if(value>bal)
clr=clrLime;

else
if(value<bal)
clr=clrTomato;

ObjectSetInteger(
0,
"INFO_EQUITY",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_EQUITY",
OBJPROP_TEXT,
DoubleToString(value,2)
);

}

void SetFreeMargin(double value)
{

color clr=clrLime;

if(value<1000)
clr=clrGold;

if(value<300)
clr=clrTomato;

ObjectSetInteger(
0,
"INFO_MARGIN",
OBJPROP_COLOR,
clr
);

ObjectSetString(
0,
"INFO_MARGIN",
OBJPROP_TEXT,
DoubleToString(value,2)
);

}

void SetLot(double value)
{

ObjectSetString(
0,
"INFO_LOT",
OBJPROP_TEXT,
DoubleToString(value,2)
);

}

void SetSL(double value)
{

ObjectSetString(
0,
"INFO_SL",
OBJPROP_TEXT,
DoubleToString(value,_Digits)
);

}

void SetTP(double value)
{

ObjectSetString(
0,
"INFO_TP",
OBJPROP_TEXT,
DoubleToString(value,_Digits)
);

}

void SetRisk(double value)
{

ObjectSetString(
0,
"INFO_RISK",
OBJPROP_TEXT,
DoubleToString(value,2)+" %"
);

}

void SetTimeFrame()
{

string tf="";

switch(_Period)
{
case PERIOD_M1: tf="M1"; break;
case PERIOD_M5: tf="M5"; break;
case PERIOD_M15: tf="M15"; break;
case PERIOD_M30: tf="M30"; break;
case PERIOD_H1: tf="H1"; break;
case PERIOD_H4: tf="H4"; break;
case PERIOD_D1: tf="D1"; break;
case PERIOD_W1: tf="W1"; break;
case PERIOD_MN1: tf="MN"; break;
default: tf="?";
}

ObjectSetInteger(
0,
"INFO_TF",
OBJPROP_COLOR,
clrDeepSkyBlue
);

ObjectSetString(
0,
"INFO_TF",
OBJPROP_TEXT,
tf
);

}

void CreateCell(
string id,
string title,
int x,
int y
)
{

ObjectCreate(
0,
"TITLE_"+id,
OBJ_LABEL,
0,
0,
0
);

ObjectSetInteger(0,"TITLE_"+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,"TITLE_"+id,OBJPROP_YDISTANCE,y);
ObjectSetInteger(0,"TITLE_"+id,OBJPROP_COLOR,clrSilver);
ObjectSetInteger(0,"TITLE_"+id,OBJPROP_FONTSIZE,8);

ObjectSetString(
0,
"TITLE_"+id,
OBJPROP_FONT,
"Segoe UI"
);

ObjectSetString(
0,
"TITLE_"+id,
OBJPROP_TEXT,
title
);

ObjectCreate(
0,
"INFO_"+id,
OBJ_LABEL,
0,
0,
0
);

ObjectSetInteger(0,"INFO_"+id,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,"INFO_"+id,OBJPROP_YDISTANCE,y+12);
ObjectSetInteger(0,"INFO_"+id,OBJPROP_COLOR,clrWhite);
ObjectSetInteger(0,"INFO_"+id,OBJPROP_FONTSIZE,10);

ObjectSetString(
0,
"INFO_"+id,
OBJPROP_FONT,
"Segoe UI Semibold"
);

ObjectSetString(
0,
"INFO_"+id,
OBJPROP_TEXT,
"-"
);

}


//**********************************************************************
private:

void CreateRow(
string id,
string title,
int y
)
{

CreateLabel(
"LBL_"+id,
20,
y,
title
);

CreateValue(
"INFO_"+id,
250,
y,
"-"
);

}

void CreateLabel(
string name,
int x,
int y,
string text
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
text);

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
string text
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
text);

ObjectSetInteger(
0,
name,
OBJPROP_SELECTABLE,
false);

}

};

#endif