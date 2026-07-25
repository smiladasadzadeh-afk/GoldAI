#ifndef GOLD_DASHBOARD_UI_MANAGER_MQH
#define GOLD_DASHBOARD_UI_MANAGER_MQH

#include "DashboardPanel.mqh"

#include "DashboardAccountUI.mqh"
#include "DashboardBrokerUI.mqh"
#include "DashboardExecutionUI.mqh"
#include "DashboardAIUI.mqh"
#include "DashboardConfidenceUI.mqh"
#include "DashboardSignalUI.mqh"
#include "DashboardSmartMoneyUI.mqh"
#include "DashboardStructureUI.mqh"
#include "DashboardRiskUI.mqh"
#include "DashboardSessionUI.mqh"
#include "DashboardNewsUI.mqh"
#include "DashboardPositionUI.mqh"
#include "DashboardPerformanceUI.mqh"
#include "DashboardStatisticsUI.mqh"
#include "DashboardHealthUI.mqh"



class CDashboardUIManager
{

private:

CDashboardPanel         Panel;

CDashboardAccountUI     Account;

CDashboardBrokerUI      Broker;

CDashboardExecutionUI   Execution;

CDashboardAIUI          AI;

CDashboardConfidenceUI  Confidence;

CDashboardSignalUI      Signal;

CDashboardSmartMoneyUI  SmartMoney;

CDashboardStructureUI   Structure;

CDashboardRiskUI        Risk;

CDashboardSessionUI     Session;

CDashboardNewsUI        News;

CDashboardPositionUI    Position;

CDashboardPerformanceUI Performance;

CDashboardStatisticsUI  Statistics;

CDashboardHealthUI      Health;

public:

void Create()
{

Panel.Create();

Account.Create();

Broker.Create();

Execution.Create();

AI.Create();

Confidence.Create();

Signal.Create();

SmartMoney.Create();

Structure.Create();

Risk.Create();

Session.Create();

News.Create();

Position.Create();

Performance.Create();

Statistics.Create();

Health.Create();

}

};

#endif