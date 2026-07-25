#ifndef GOLD_DASHBOARD_LAYOUT_MQH
#define GOLD_DASHBOARD_LAYOUT_MQH

//========================
// Dashboard Position
//========================

const int DASH_LEFT=20;
const int DASH_TOP=70;

const int PANEL_W=170;
const int PANEL_H=150;

const int GAP_X=15;
const int GAP_Y=12;

const int COL1=DASH_LEFT;
const int COL2=COL1+PANEL_W+GAP_X;
const int COL3=COL2+PANEL_W+GAP_X;
const int COL4=COL3+PANEL_W+GAP_X;

const int ROW1=DASH_TOP;
const int ROW2=ROW1+PANEL_H+GAP_Y;
const int ROW3=ROW2+PANEL_H+GAP_Y;

#endif