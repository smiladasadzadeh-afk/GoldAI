#ifndef GOLD_DASHBOARD_LAYOUT_MQH
#define GOLD_DASHBOARD_LAYOUT_MQH

//====================================================
// GOLD AI DASHBOARD v4 PROFESSIONAL
//====================================================

// Dashboard Position
const int DASH_LEFT = 20;
const int DASH_TOP  = 35;

// Panel Size
const int PANEL_W = 170;
const int PANEL_H = 155;

// Space
const int GAP_X = 18;
const int GAP_Y = 78;

//----------------------------------------------------
// Columns
//----------------------------------------------------

const int COL1 = DASH_LEFT;

const int COL2 = COL1 + PANEL_W + GAP_X;

const int COL3 = COL2 + PANEL_W + GAP_X;

const int COL4 = COL3 + PANEL_W + GAP_X;

//----------------------------------------------------
// Rows
//----------------------------------------------------

const int ROW1 = DASH_TOP;

const int ROW2 = ROW1 + PANEL_H + GAP_Y;

const int ROW3 = ROW2 + PANEL_H + GAP_Y;

#endif