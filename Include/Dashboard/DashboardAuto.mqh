#ifndef GOLD_DASHBOARD_AUTO_MQH
#define GOLD_DASHBOARD_AUTO_MQH


void CreateLabel(
string name,
int x,
int y,
string text,
color clr,
int size
)
{

ObjectCreate(0,name,OBJ_LABEL,0,0,0);

ObjectSetInteger(0,name,OBJPROP_XDISTANCE,x);
ObjectSetInteger(0,name,OBJPROP_YDISTANCE,y);

ObjectSetInteger(0,name,OBJPROP_COLOR,clr);

ObjectSetInteger(0,name,OBJPROP_FONTSIZE,size);

ObjectSetString(0,name,OBJPROP_FONT,"Segoe UI");

ObjectSetString(0,name,OBJPROP_TEXT,text);

}


class CDashboardAuto
{

private:

string m_status;

bool m_trading;

bool m_permission;

bool m_session;

bool m_news;

bool m_filters;

bool m_spread;

bool m_risk;

bool m_ai;

bool m_position;

string m_reason;


public:

CDashboardAuto()
{

m_status="IDLE";

m_trading=false;

m_permission=false;

m_session=false;

m_news=false;

m_filters=false;

m_spread=false;

m_risk=false;

m_ai=false;

m_position=false;

m_reason="-";

}


void Create()
{

int x=20;

int y=550;

//CreateLabel(
//"AUTO_TITLE",
//x,
//y,
//"AUTO TRADING",
//clrGold,
//10
//);
//
//y+=25;
//
//CreateLabel(
//"AUTO_TRADING",
//x,
//y,
//"Trading : ---",
//clrWhite,
//9
//);
//
//y+=18;
//
//CreateLabel(
//"AUTO_PERMISSION",
//x,
//y,
//"Permission : ---",
//clrWhite,
//9
//);
//
//y+=18;
//
//CreateLabel(
//"AUTO_SESSION",
//x,
//y,
//"Session : ---",
//clrWhite,
//9
//);
//
//y+=18;
//
//CreateLabel(
//"AUTO_FILTERS",
//x,
//y,
//"Filters : ---",
//clrWhite,
//9
//);
//
//y+=18;
//
//CreateLabel(
//"AUTO_NEWS",
//x,
//y,
//"News : ---",
//clrWhite,
//9
//);
//
//y+=18;
//
//CreateLabel(
//"AUTO_SPREAD",
//x,
//y,
//"Spread : ---",
//clrWhite,
//9
//);
//
//y+=18;
//
//CreateLabel(
//"AUTO_RISK",
//x,
//y,
//"Risk : ---",
//clrWhite,
//9
//);
//
//y+=18;
//
//CreateLabel(
//"AUTO_AI",
//x,
//y,
//"AI : ---",
//clrWhite,
//9
//);
//
//y+=18;
//
//CreateLabel(
//"AUTO_POSITION",
//x,
//y,
//"Position : ---",
//clrWhite,
//9
//);
//
//y+=18;
//
//CreateLabel(
//"AUTO_REASON",
//x,
//y,
//"Reason : ---",
//clrSilver,
//9
//);

}
void SetStatus(string value)
{

m_status=value;

ObjectSetString(
0,
"AUTO_TITLE",
OBJPROP_TEXT,
"AUTO : "+value
);

}

void SetTrading(bool value)
{

m_trading=value;

ObjectSetString(
0,
"AUTO_TRADING",
OBJPROP_TEXT,
"Trading : "+string(value?"ON":"OFF")
);

ObjectSetInteger(
0,
"AUTO_TRADING",
OBJPROP_COLOR,
value?clrLime:clrTomato
);

}

void SetPermission(bool value)
{

m_permission=value;

ObjectSetString(
0,
"AUTO_PERMISSION",
OBJPROP_TEXT,
"Permission : "+string(value?"YES":"NO")
);

ObjectSetInteger(
0,
"AUTO_PERMISSION",
OBJPROP_COLOR,
value?clrLime:clrTomato
);

}

void SetSession(bool value)
{

m_session=value;

ObjectSetString(
0,
"AUTO_SESSION",
OBJPROP_TEXT,
"Session : "+string(value?"OPEN":"CLOSED")
);

ObjectSetInteger(
0,
"AUTO_SESSION",
OBJPROP_COLOR,
value?clrLime:clrTomato
);

}

void SetFilters(bool value)
{

m_filters=value;

ObjectSetString(
0,
"AUTO_FILTERS",
OBJPROP_TEXT,
"Filters : "+string(value?"PASS":"BLOCK")
);

ObjectSetInteger(
0,
"AUTO_FILTERS",
OBJPROP_COLOR,
value?clrLime:clrTomato
);

}

void SetNews(bool value)
{

m_news=value;

ObjectSetString(
0,
"AUTO_NEWS",
OBJPROP_TEXT,
"News : "+string(value?"CLEAR":"BLOCK")
);

ObjectSetInteger(
0,
"AUTO_NEWS",
OBJPROP_COLOR,
value?clrLime:clrTomato
);

}


void SetSpread(bool value)
{

m_spread=value;

ObjectSetString(
0,
"AUTO_SPREAD",
OBJPROP_TEXT,
"Spread : "+string(value?"PASS":"BLOCK"));

ObjectSetInteger(
0,
"AUTO_SPREAD",
OBJPROP_COLOR,
value?clrLime:clrTomato);

}

void SetRisk(bool value)
{

m_risk=value;

ObjectSetString(
0,
"AUTO_RISK",
OBJPROP_TEXT,
"Risk : "+string(value?"SAFE":"HIGH"));

ObjectSetInteger(
0,
"AUTO_RISK",
OBJPROP_COLOR,
value?clrLime:clrTomato);

}

void SetAI(bool value)
{

m_ai=value;

ObjectSetString(
0,
"AUTO_AI",
OBJPROP_TEXT,
"AI : "+string(value?"READY":"BLOCK"));

ObjectSetInteger(
0,
"AUTO_AI",
OBJPROP_COLOR,
value?clrLime:clrTomato);

}

void SetPosition(bool value)
{

m_position=value;

ObjectSetString(
0,
"AUTO_POSITION",
OBJPROP_TEXT,
"Position : "+string(value?"OPEN":"NONE"));

ObjectSetInteger(
0,
"AUTO_POSITION",
OBJPROP_COLOR,
value?clrGold:clrWhite);

}

void SetReason(string value)
{

m_reason=value;

ObjectSetString(
0,
"AUTO_REASON",
OBJPROP_TEXT,
"Reason : "+value);

}

};

#endif