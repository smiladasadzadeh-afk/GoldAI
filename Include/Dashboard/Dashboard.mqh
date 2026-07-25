#ifndef GOLD_DASHBOARD_MQH
#define GOLD_DASHBOARD_MQH


class CDashboard
{

private:

string text;


public:


void Update(
string symbol,
double price,
int score,
int confidence,
int sessionScore,
int volatilityScore,
int atrScore,
int killZoneScore,
int trendQualityScore,
int liquidityQualityScore,
int orderBlockQualityScore,
int fvgQualityScore,
int fvdlScore,
int manipulationScore,
int expansionScore,
int equalLevelScore,
int sequenceScore,
int newsScore,


double atrValue,
string session,
string killZone,
string trendQuality,
string liquidityQuality,
string orderBlockQuality,
string fvgQuality,
string fvdlState,
string manipulationState,
string expansionState,
string equalLevelState,
string sequenceState,
string newsState,
string trend,
string decision
)
{


text =
"=========================\n"+
" GoldAI XAUUSD PRO\n"+
"=========================\n"+
"Symbol: "+symbol+"\n"+
"Price: "+DoubleToString(price,2)+"\n"+
"Session: "+session+"\n"+
"Session Score: "+IntegerToString(sessionScore)+"\n"+
"Volatility: "+IntegerToString(volatilityScore)+"\n"+
"ATR Score: "+IntegerToString(atrScore)+"\n"+
"ATR: "+DoubleToString(atrValue,2)+"\n"+
"Kill Zone: "+killZone+"\n"+
"KillZone Score: "+IntegerToString(killZoneScore)+"\n"+
"Trend Quality: "+trendQuality+"\n"+
"Trend Score: "+IntegerToString(trendQualityScore)+"\n"+
"Liquidity Quality: "+liquidityQuality+"\n"+
"Liquidity Score: "+IntegerToString(liquidityQualityScore)+"\n"+
"OrderBlock Quality: "+orderBlockQuality+"\n"+
"OrderBlock Score: "+IntegerToString(orderBlockQualityScore)+"\n"+
"FVG Quality: "+fvgQuality+"\n"+
"FVG Score: "+IntegerToString(fvgQualityScore)+"\n"+
"FVDL : "+fvdlState+"\n"+
"FVDL Score : "+IntegerToString(fvdlScore)+"\n"+
"Manipulation : "+manipulationState+"\n"+
"Manipulation Score : "+IntegerToString(manipulationScore)+"\n"+
"Expansion : "+expansionState+"\n"+
"Expansion Score : "+IntegerToString(expansionScore)+"\n"+
"News : "+newsState+"\n"+
"News Score : "+IntegerToString(newsScore)+"\n"+
"Equal Level : "+equalLevelState+"\n"+
"Equal Level Score : "+IntegerToString(equalLevelScore)+"\n"+
"Sequence : "+sequenceState+"\n"+
"Sequence Score : "+IntegerToString(sequenceScore)+"\n"+
"Trend: "+trend+"\n"+
"Score: "+IntegerToString(score)+"\n"+

"Confidence: "+IntegerToString(confidence)+"%\n"+

"Decision: "+decision+"\n"+
"=========================\n"+
"=========================";


Comment(text);


}


};


#endif