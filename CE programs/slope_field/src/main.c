/*
 *--------------------------------------
 * Program Name: SLOPEFLD
 * Author: Charles Price
 * License:
 * Description: Slope field plotter for dy/dx = f(x, y)
 *              (IB Computer Science IA)
 *
 * Before running: type the equation in Y1 in the normal [y=]
 * editor, using X and Y (Y is [alpha][1]). For example Y1 = X-Y
 * means dy/dx = x - y. Angles follow the calculator's MODE setting.
 *
 * Keys
 *   Graph screen:  arrows pan   [+] zoom in   [-] zoom out
 *                  [zoom] square the window
 *                  [window] edit settings   [clear] quit
 *   Window screen: [up]/[down] move   0-9 . (-) type a value
 *                  [del] backspace   [clear] erase entry
 *                  [enter] next      [graph] draw
 *--------------------------------------
*/

#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>     /* NULL */
#include <math.h>       /* sinf, cosf, sqrtf, fabsf, floorf, ceilf */
#include <tice.h>
#include <graphx.h>
#include <ti/getcsc.h>  /* os_GetCSC() and the sk_ key codes */
#include <ti/vars.h>    /* Y1, X, Y and Ans variables              */
#include <ti/real.h>    /* the OS number type real_t               */
#include <ti/error.h>   /* OS error codes like OS_E_SYNTAX         */

/*
 *--------------------------------------
 * Notes on the CE toolchain
 *  - Use `float` for decimals. On the CE, `double` is the same
 *    32-bit size as `float`, so there is no extra precision to gain.
 *  - Write decimal constants with an f suffix: 0.5f, 10.0f
 *  - Use the float math functions: sinf(), cosf(), sqrtf(), fabsf()
 *  - `int` is only 24 bits on the CE (max about 8 million).
 *    Use uint32_t / int32_t when you need bigger whole numbers.
 *  - graphx cannot print floats, so fmt_float() turns one into text.
 *--------------------------------------
*/

/* ---- Config ---- */

/* Graph area on the LCD. 265 x 165 is the size of the TI-OS graph
 * area (default window gives dX = 20/264, dY = 20/164).
 * GRAPH_LEFT / GRAPH_TOP are approximate: compare with a screenshot
 * of the real graph screen and adjust if needed. */
#define GRAPH_W     265
#define GRAPH_H     165
#define GRAPH_LEFT  27
#define GRAPH_TOP   52
#define STATUS_H    30      /* height of the bar across the top */

/* Default viewing window, same as ZStandard in TI-OS */
#define X_MIN  -10.0f
#define X_MAX   10.0f
#define X_SCL    1.0f
#define Y_MIN  -10.0f
#define Y_MAX   10.0f
#define Y_SCL    1.0f

/* Default grid size. 16 x 10 makes square cells of about 16.5 px. */
#define DEFAULT_COLS 16
#define DEFAULT_ROWS 10

/* Largest grid the user may ask for. These size the field array,
 * so they must be constants. */
#define GRID_MAX_COLS 40
#define GRID_MAX_ROWS 30

/* Length of each slope line as a fraction of the smaller grid
 * step (dx or dy). 1.0 would make neighbouring lines touch. */
#define SEG_SCALE 0.8f

#define TICK_LEN  2         /* pixels a tick mark sticks out from an axis */

/* Slopes bigger than this are drawn as vertical lines
 * (m * m would overflow a float well before m reaches 1e19) */
#define SLOPE_VERTICAL 1e15f

#define ENTRY_MAX 9         /* most characters the user can type for a value */
#define VALUE_MAX 99999.0f  /* largest size of a window value */

/* Colors: palette slots we fill in ourselves (see set_colors) */
#define COLOR_BLACK   0
#define COLOR_WHITE   255
#define COLOR_BORDER  1     /* area around the graph */
#define COLOR_STATUS  2     /* status bar */
#define COLOR_AXES    3
#define COLOR_FIELD   4     /* slope lines */
#define COLOR_SELECT  5     /* highlighted row in the window editor */
#define COLOR_ERROR   6     /* error messages */
#define COLOR_DIM     7     /* faded dots of the busy spinner */

/* How far one arrow press moves the window, as a fraction of its
 * width or height (0.25 = a quarter of the screen) */
#define PAN_FRACTION  0.25f

/* [+] divides the width and height of the window by this,
 * [-] multiplies them by it. The centre stays put. */
#define ZOOM_FACTOR   2.0f

/* Smallest width or height allowed when zooming in. Much smaller
 * and floats can't tell neighbouring grid points apart. */
#define MIN_RANGE     0.001f

/* Busy spinner: a ring of dots in the status bar, top right */
#define SPIN_X        300   /* centre of the ring */
#define SPIN_Y        15
#define SPIN_DOTS     8

/*
 *--------------------------------------
 * Window
 *  The math coordinates shown in the graph area, like the
 *  [window] menu in TI-OS.
 *--------------------------------------
*/
typedef struct
{
    float x_min, x_max, x_scl;
    float y_min, y_max, y_scl;
} Window;

/*
 *--------------------------------------
 * Grid
 *  Describes which (x, y) point each [row][col] index of the
 *  field array stands for. Both directions are arithmetic sequences:
 *      x of column c = x_min + c * dx
 *      y of row    r = y_min + r * dy
 *  so row 0 is the bottom of the window and column 0 is the left.
 *  The points sit in the middle of equal cells, so the first term
 *  is half a step in from the edge of the window.
 *--------------------------------------
*/
typedef struct
{
    float x_min;    /* first term of the x sequence (column 0) */
    float y_min;    /* first term of the y sequence (row 0)    */
    float dx;       /* common difference between columns       */
    float dy;       /* common difference between rows          */
    uint8_t cols;   /* number of columns actually used         */
    uint8_t rows;   /* number of rows actually used            */
} Grid;

/*
 *--------------------------------------
 * Vec2
 *  A 2D vector (u, v). Each grid point stores the unit vector
 *  pointing in the direction of the slope there:
 *      G = sqrt(1 + m^2)
 *      (u, v) = (1/G, m/G)
 *--------------------------------------
*/
typedef struct
{
    float u;    /* x component */
    float v;    /* y component */
} Vec2;

/* The rows of the window editor, in the order they are shown */
enum
{
    S_XMIN, S_XMAX, S_XSCL,
    S_YMIN, S_YMAX, S_YSCL,
    S_COLS, S_ROWS,
    S_COUNT
};

static const char *setting_label[S_COUNT] =
{
    "Xmin=", "Xmax=", "Xscl=",
    "Ymin=", "Ymax=", "Yscl=",
    "Cols=", "Rows="
};

/*
 *--------------------------------------
 * Globals
 *--------------------------------------
*/
static Window win;
static uint8_t grid_cols = DEFAULT_COLS;    /* chosen by the user */
static uint8_t grid_rows = DEFAULT_ROWS;
static Grid grid;
static Vec2 field[GRID_MAX_ROWS][GRID_MAX_COLS];     /* field[row][col] */
static real_t saved_x, saved_y; /* user's X and Y, put back on exit */

/*
 *--------------------------------------
 * Declare Functions
 *--------------------------------------
*/
/* math */
static int slope_at(float x, float y, float *m);
static bool is_math_error(int err);
static void grid_init(Grid *g, const Window *w, uint8_t cols, uint8_t rows);
static float grid_x(const Grid *g, uint8_t col);
static float grid_y(const Grid *g, uint8_t row);
static Vec2 slope_to_unit(float m);
static int sample_field(const Grid *g);

/* graph screen */
static int to_px(const Window *w, float x);
static int to_py(const Window *w, float y);
static void set_colors(void);
static void draw_status(const char *text);
static void draw_frame(void);
static void draw_axes(const Window *w);
static void draw_field(const Window *w, const Grid *g);
static void draw_graph(void);

static void show_halt(const char *line1, const char *line2);
static bool pan_window(Window *w, sk_key_t key);
static bool square_window(Window *w);
static bool zoom_window(Window *w, float factor);
static void busy_begin(void);
static void busy_step(void);
static void busy_end(void);
static const char *error_name(int err);

/* window editor */
static void window_editor(void);
static void draw_editor(const float val[], uint8_t sel,
                        const char *entry, const char *msg);
static const char *check_settings(const float val[]);
static char key_to_char(sk_key_t key);
static bool parse_float(const char *s, float *out);
static void fmt_float(float f, char *out);
static sk_key_t wait_key(void);


//Main

int main(void)
{
    win.x_min = X_MIN;  win.x_max = X_MAX;  win.x_scl = X_SCL;
    win.y_min = Y_MIN;  win.y_max = Y_MAX;  win.y_scl = Y_SCL;

    /* We overwrite X and Y while sampling, so keep the user's values */
    os_GetRealVar(OS_VAR_X, &saved_x);
    os_GetRealVar(OS_VAR_Y, &saved_y);

    /* Init graphics */
    gfx_Begin();
    set_colors();
    gfx_SetDrawBuffer();

    /* Halt if there is no equation in Y1 */
    equ_t *y1 = os_GetEquationData(OS_VAR_Y1, NULL);
    if (y1 == NULL || y1->len == 0)
    {
        show_halt("Y1 is empty.",
                  "Type dy/dx in Y1 with [y=], then run again.");
        gfx_End();
        return 0;
    }

    for (;;)
    {
        /* Rebuild the grid and field from the current settings */
        grid_init(&grid, &win, grid_cols, grid_rows);
        busy_begin();
        int err = sample_field(&grid);
        busy_end();
        if (err != 0)
        {
            /* Y1 can't be evaluated at all (e.g. a syntax error) */
            show_halt(error_name(err),
                      "Fix Y1 with [y=], then run again.");
            break;
        }

        draw_graph();

        /* Wait on the graph screen for an arrow, [window] or [clear] */
        sk_key_t key;
        bool redraw = false;
        while (!redraw)
        {
            key = wait_key();
            if (key == sk_Clear)
            {
                break;
            }
            else if (key == sk_Window)
            {
                window_editor();
                redraw = true;
            }
            else if (key == sk_Zoom)
            {
                redraw = square_window(&win);
            }
            else if (key == sk_Add)
            {
                redraw = zoom_window(&win, 1.0f / ZOOM_FACTOR);   /* in  */
            }
            else if (key == sk_Sub)
            {
                redraw = zoom_window(&win, ZOOM_FACTOR);          /* out */
            }
            else
            {
                redraw = pan_window(&win, key);  /* false if not an arrow */
            }
        }

        if (key == sk_Clear)
        {
            break;
        }
    }

    /* Cleanup: give the user back their X and Y */
    os_SetRealVar(OS_VAR_X, &saved_x);
    os_SetRealVar(OS_VAR_Y, &saved_y);
    gfx_End();
    return 0;
}


/*
 *--------------------------------------
 * Define Functions
 *--------------------------------------
*/

/* ---- Math ---- */

/* The differential equation dy/dx = f(x, y), taken from Y1.
 * Stores x and y in the OS variables X and Y, has the OS evaluate
 * Y1, and reads the answer from Ans into *m.
 * Returns 0, or the OS error code if Y1 couldn't be evaluated. */
static int slope_at(float x, float y, float *m)
{
    real_t rx = os_FloatToReal(x);
    real_t ry = os_FloatToReal(y);
    uint8_t type;
    real_t *ans;
    int err;

    os_SetRealVar(OS_VAR_X, &rx);
    os_SetRealVar(OS_VAR_Y, &ry);

    err = os_EvalVar(OS_VAR_Y1);
    if (err != 0) return err;

    ans = os_GetAnsData(&type);
    if (ans == NULL || type != OS_TYPE_REAL)
    {
        *m = NAN;               /* e.g. a complex answer in a+bi mode */
        return 0;
    }
    *m = os_RealToFloat(ans);
    return 0;
}

/* Errors that only mean "no slope at this point", like 1/0 or ln(-1).
 * Only the low bits name the error (OS_E_MASK), so compare those. */
static bool is_math_error(int err)
{
    static const int math_errors[] =
    {
        OS_E_OVERFLOW, OS_E_DIVBY0, OS_E_DOMAIN, OS_E_NONREAL
    };
    for (uint8_t i = 0; i < 4; i++)
    {
        if (((err ^ math_errors[i]) & OS_E_MASK) == 0) return true;
    }
    return false;
}

/* Split the window into cols x rows equal cells and put one
 * grid point in the middle of each cell. */
static void grid_init(Grid *g, const Window *w, uint8_t cols, uint8_t rows)
{
    g->cols = cols;
    g->rows = rows;
    g->dx = (w->x_max - w->x_min) / (float)g->cols;
    g->dy = (w->y_max - w->y_min) / (float)g->rows;
    g->x_min = w->x_min + g->dx / 2.0f;
    g->y_min = w->y_min + g->dy / 2.0f;
}

/* x value of a column: nth term of the x sequence */
static float grid_x(const Grid *g, uint8_t col)
{
    return g->x_min + (float)col * g->dx;
}

/* y value of a row: nth term of the y sequence */
static float grid_y(const Grid *g, uint8_t row)
{
    return g->y_min + (float)row * g->dy;
}

/* Turn a slope m into the unit vector pointing along it.
 * G is the length of the vector (1, m), so dividing by G
 * makes the length 1. G >= 1, so there is no divide by zero.
 *
 * Special cases:
 *  - m is not a number (like ln(-1) or 0/0): store (0, 0),
 *    which can't be a unit vector, so draw_field skips it.
 *  - m is huge or infinite (like 1/0): straight up or down. */
static Vec2 slope_to_unit(float m)
{
    Vec2 vec;

    if (m != m)                         /* only NaN is not equal to itself */
    {
        vec.u = 0.0f;
        vec.v = 0.0f;
        return vec;
    }
    if (fabsf(m) > SLOPE_VERTICAL)
    {
        vec.u = 0.0f;
        vec.v = (m > 0.0f) ? 1.0f : -1.0f;
        return vec;
    }

    float G = sqrtf(1.0f + m * m);
    vec.u = 1.0f / G;
    vec.v = m / G;
    return vec;
}

/* Visit every grid point and store its unit vector in field[row][col].
 * A math error at a point leaves that point undefined (NAN slope).
 * Any other error stops sampling and is returned; 0 means success. */
static int sample_field(const Grid *g)
{
    for (uint8_t row = 0; row < g->rows; row++)
    {
        float y = grid_y(g, row);
        for (uint8_t col = 0; col < g->cols; col++)
        {
            float x = grid_x(g, col);
            float m;
            int err = slope_at(x, y, &m);

            if (err != 0)
            {
                if (!is_math_error(err)) return err;
                m = NAN;
            }
            field[row][col] = slope_to_unit(m);
            busy_step();        /* turn the spinner a little */
        }
    }
    return 0;
}

/* ---- Math coordinates -> pixels ---- */

/* x_min lands on the left pixel column, x_max on the right one.
 * Adding 0.5 before floorf rounds to the nearest pixel. */
static int to_px(const Window *w, float x)
{
    float t = (x - w->x_min) / (w->x_max - w->x_min);   /* 0 to 1 */
    return GRAPH_LEFT + (int)floorf(t * (GRAPH_W - 1) + 0.5f);
}

/* Screen rows count DOWN from the top, so y_max is the top row */
static int to_py(const Window *w, float y)
{
    float t = (w->y_max - y) / (w->y_max - w->y_min);   /* 0 to 1 */
    return GRAPH_TOP + (int)floorf(t * (GRAPH_H - 1) + 0.5f);
}

/* ---- Graph screen ---- */

/* Fill our palette slots with exact RGB colors */
static void set_colors(void)
{
    gfx_palette[COLOR_BORDER] = gfx_RGBTo1555(222, 222, 222);
    gfx_palette[COLOR_STATUS] = gfx_RGBTo1555(190, 190, 190);
    gfx_palette[COLOR_AXES]   = gfx_RGBTo1555(0, 0, 0);
    gfx_palette[COLOR_FIELD]  = gfx_RGBTo1555(0, 0, 220);
    gfx_palette[COLOR_SELECT] = gfx_RGBTo1555(170, 200, 255);
    gfx_palette[COLOR_ERROR]  = gfx_RGBTo1555(200, 0, 0);
    gfx_palette[COLOR_DIM]    = gfx_RGBTo1555(120, 120, 120);
}

/* Grey bar across the top of the screen with some text in it */
static void draw_status(const char *text)
{
    gfx_SetColor(COLOR_STATUS);
    gfx_FillRectangle_NoClip(0, 0, GFX_LCD_WIDTH, STATUS_H);
    gfx_SetTextScale(1, 1);
    gfx_SetTextFGColor(COLOR_BLACK);
    gfx_SetTextBGColor(COLOR_STATUS);
    gfx_SetTextTransparentColor(COLOR_STATUS);
    gfx_PrintStringXY(text, 6, 11);
}

/* Status bar, border and a blank graph area */
static void draw_frame(void)
{
    gfx_SetClipRegion(0, 0, GFX_LCD_WIDTH, GFX_LCD_HEIGHT);
    gfx_FillScreen(COLOR_BORDER);
    draw_status("");
    gfx_PrintStringXY("arrows pan    [+] [-] zoom in / out", 6, 5);
    gfx_PrintStringXY("[zoom] square   [window]   [clear] quit", 6, 18);

    gfx_SetColor(COLOR_WHITE);
    gfx_FillRectangle_NoClip(GRAPH_LEFT, GRAPH_TOP, GRAPH_W, GRAPH_H);

    /* From here on, lines are cut off at the edge of the graph area */
    gfx_SetClipRegion(GRAPH_LEFT, GRAPH_TOP,
                      GRAPH_LEFT + GRAPH_W, GRAPH_TOP + GRAPH_H);
}

/* x and y axes with a tick mark every x_scl / y_scl.
 * A scale of 0 means no tick marks, like TI-OS. */
static void draw_axes(const Window *w)
{
    int ax = to_px(w, 0.0f);    /* pixel column of the y-axis */
    int ay = to_py(w, 0.0f);    /* pixel row of the x-axis    */
    bool x_axis_on = (w->y_min <= 0.0f && w->y_max >= 0.0f);
    bool y_axis_on = (w->x_min <= 0.0f && w->x_max >= 0.0f);

    gfx_SetColor(COLOR_AXES);

    if (x_axis_on)
    {
        gfx_Line(GRAPH_LEFT, ay, GRAPH_LEFT + GRAPH_W - 1, ay);
        if (w->x_scl > 0.0f)
        {
            /* first and last multiples of x_scl inside the window */
            int32_t k0 = (int32_t)ceilf(w->x_min / w->x_scl);
            int32_t k1 = (int32_t)floorf(w->x_max / w->x_scl);
            /* skip ticks that would be packed closer than 2 pixels */
            if (k1 - k0 < GRAPH_W / 2)
            {
                for (int32_t k = k0; k <= k1; k++)
                {
                    int px = to_px(w, (float)k * w->x_scl);
                    gfx_Line(px, ay - TICK_LEN, px, ay + TICK_LEN);
                }
            }
        }
    }

    if (y_axis_on)
    {
        gfx_Line(ax, GRAPH_TOP, ax, GRAPH_TOP + GRAPH_H - 1);
        if (w->y_scl > 0.0f)
        {
            int32_t k0 = (int32_t)ceilf(w->y_min / w->y_scl);
            int32_t k1 = (int32_t)floorf(w->y_max / w->y_scl);
            if (k1 - k0 < GRAPH_H / 2)
            {
                for (int32_t k = k0; k <= k1; k++)
                {
                    int py = to_py(w, (float)k * w->y_scl);
                    gfx_Line(ax - TICK_LEN, py, ax + TICK_LEN, py);
                }
            }
        }
    }
}

/* One line per grid point, centred on the point:
 *   one end   = point + half * (u, v)
 *   other end = point - half * (u, v)
 * Done in math coordinates, then both ends are turned into pixels. */
static void draw_field(const Window *w, const Grid *g)
{
    float step = (g->dx < g->dy) ? g->dx : g->dy;
    float half = SEG_SCALE * step / 2.0f;

    gfx_SetColor(COLOR_FIELD);

    for (uint8_t row = 0; row < g->rows; row++)
    {
        float y = grid_y(g, row);
        for (uint8_t col = 0; col < g->cols; col++)
        {
            float x = grid_x(g, col);
            Vec2 d = field[row][col];

            if (d.u == 0.0f && d.v == 0.0f) continue;   /* slope undefined */

            float x1 = x + half * d.u;
            float y1 = y + half * d.v;
            float x2 = x - half * d.u;
            float y2 = y - half * d.v;

            gfx_Line(to_px(w, x1), to_py(w, y1),
                     to_px(w, x2), to_py(w, y2));
        }
    }
}

/* Draw the whole graph screen and show it */
static void draw_graph(void)
{
    draw_frame();
    draw_axes(&win);
    draw_field(&win, &grid);
    gfx_SwapDraw();
}

/* ---- Panning ---- */

/* Move the window one step in the arrow's direction.
 * Returns true if it moved (so the graph needs redrawing). */
static bool pan_window(Window *w, sk_key_t key)
{
    float dx = (w->x_max - w->x_min) * PAN_FRACTION;
    float dy = (w->y_max - w->y_min) * PAN_FRACTION;
    Window moved = *w;

    switch (key)
    {
        case sk_Left:  moved.x_min -= dx; moved.x_max -= dx; break;
        case sk_Right: moved.x_min += dx; moved.x_max += dx; break;
        case sk_Up:    moved.y_min += dy; moved.y_max += dy; break;
        case sk_Down:  moved.y_min -= dy; moved.y_max -= dy; break;
        default:       return false;
    }

    /* Stay inside the range the window editor can show */
    if (fabsf(moved.x_min) > VALUE_MAX || fabsf(moved.x_max) > VALUE_MAX ||
        fabsf(moved.y_min) > VALUE_MAX || fabsf(moved.y_max) > VALUE_MAX)
    {
        return false;
    }

    *w = moved;
    return true;
}

/* ---- Squaring ---- */

/* Make one pixel cover the same distance in x and y, like ZSquare.
 * The size of a pixel in each direction is
 *     px_w = (x_max - x_min) / (GRAPH_W - 1)
 *     px_h = (y_max - y_min) / (GRAPH_H - 1)
 * The smaller one is stretched to match the larger, keeping the
 * centre of the window where it is, so the view only gets bigger.
 * Returns true if the window changed. */
static bool square_window(Window *w)
{
    float px_w = (w->x_max - w->x_min) / (float)(GRAPH_W - 1);
    float px_h = (w->y_max - w->y_min) / (float)(GRAPH_H - 1);
    Window sq = *w;

    if (px_w < px_h)
    {
        /* x is squashed: widen x to use px_h */
        float centre = (w->x_min + w->x_max) / 2.0f;
        float half = px_h * (float)(GRAPH_W - 1) / 2.0f;
        sq.x_min = centre - half;
        sq.x_max = centre + half;
    }
    else if (px_h < px_w)
    {
        /* y is squashed: make y taller to use px_w */
        float centre = (w->y_min + w->y_max) / 2.0f;
        float half = px_w * (float)(GRAPH_H - 1) / 2.0f;
        sq.y_min = centre - half;
        sq.y_max = centre + half;
    }
    else
    {
        return false;       /* already square */
    }

    /* Stay inside the range the window editor can show */
    if (fabsf(sq.x_min) > VALUE_MAX || fabsf(sq.x_max) > VALUE_MAX ||
        fabsf(sq.y_min) > VALUE_MAX || fabsf(sq.y_max) > VALUE_MAX)
    {
        return false;
    }

    *w = sq;
    return true;
}

/* ---- Zooming ---- */

/* Scale the window around its centre: factor < 1 zooms in,
 * factor > 1 zooms out. Returns true if the window changed. */
static bool zoom_window(Window *w, float factor)
{
    float cx = (w->x_min + w->x_max) / 2.0f;
    float cy = (w->y_min + w->y_max) / 2.0f;
    float half_w = (w->x_max - w->x_min) / 2.0f * factor;
    float half_h = (w->y_max - w->y_min) / 2.0f * factor;
    Window z = *w;

    z.x_min = cx - half_w;
    z.x_max = cx + half_w;
    z.y_min = cy - half_h;
    z.y_max = cy + half_h;

    /* Don't zoom in so far that floats lose track, or out past
     * the range the window editor can show */
    if (2.0f * half_w < MIN_RANGE || 2.0f * half_h < MIN_RANGE)
    {
        return false;
    }
    if (fabsf(z.x_min) > VALUE_MAX || fabsf(z.x_max) > VALUE_MAX ||
        fabsf(z.y_min) > VALUE_MAX || fabsf(z.y_max) > VALUE_MAX)
    {
        return false;
    }

    *w = z;
    return true;
}

/* ---- Busy spinner ----
 * While Y1 is being evaluated, a ring of dots spins in the status bar.
 * It draws straight onto the visible screen (not the hidden buffer),
 * so it shows up while the old graph is still on screen. */

static uint8_t spin_step;   /* which dot is the bright one */

/* Dot positions around a circle of radius 7, worked out ahead of
 * time so we don't need sin/cos for every frame */
static const int8_t spin_dx[SPIN_DOTS] = { 0,  5,  7,  5,  0, -5, -7, -5 };
static const int8_t spin_dy[SPIN_DOTS] = { -7, -5, 0,  5,  7,  5,  0, -5 };

static void busy_begin(void)
{
    gfx_SetDrawScreen();
    gfx_SetClipRegion(0, 0, GFX_LCD_WIDTH, GFX_LCD_HEIGHT);
    draw_status("Calculating...");
    spin_step = 0;
    busy_step();
}

static void busy_step(void)
{
    /* clear the spinner's square, then draw every dot: the current
     * one black, the two behind it grey, the rest faded */
    gfx_SetColor(COLOR_STATUS);
    gfx_FillRectangle_NoClip(SPIN_X - 9, SPIN_Y - 9, 19, 19);

    for (uint8_t i = 0; i < SPIN_DOTS; i++)
    {
        uint8_t behind = (uint8_t)((spin_step - i + SPIN_DOTS) % SPIN_DOTS);
        if (behind == 0)      gfx_SetColor(COLOR_BLACK);
        else if (behind <= 2) gfx_SetColor(COLOR_DIM);
        else                  gfx_SetColor(COLOR_BORDER);
        gfx_FillRectangle_NoClip(SPIN_X + spin_dx[i] - 1,
                                 SPIN_Y + spin_dy[i] - 1, 3, 3);
    }

    spin_step = (uint8_t)((spin_step + 1) % SPIN_DOTS);
}

static void busy_end(void)
{
    gfx_SetDrawBuffer();    /* back to drawing off screen */
}

/* ---- Halting ---- */

/* Show why the program has to stop, then wait for a key */
static void show_halt(const char *line1, const char *line2)
{
    gfx_SetClipRegion(0, 0, GFX_LCD_WIDTH, GFX_LCD_HEIGHT);
    gfx_FillScreen(COLOR_WHITE);
    draw_status("SLOPE FIELD stopped");

    gfx_SetTextScale(1, 1);
    gfx_SetTextBGColor(COLOR_WHITE);
    gfx_SetTextTransparentColor(COLOR_WHITE);
    gfx_SetTextFGColor(COLOR_ERROR);
    gfx_PrintStringXY(line1, 8, 60);
    gfx_SetTextFGColor(COLOR_BLACK);
    gfx_PrintStringXY(line2, 8, 80);
    gfx_PrintStringXY("Press any key to quit.", 8, 110);
    gfx_SwapDraw();

    wait_key();
}

/* A readable name for an OS error code, like the ERR: screen */
static const char *error_name(int err)
{
    static const struct { int code; const char *name; } names[] =
    {
        { OS_E_SYNTAX,    "Error in Y1: SYNTAX"    },
        { OS_E_DATATYPE,  "Error in Y1: DATA TYPE" },
        { OS_E_ARGUMENT,  "Error in Y1: ARGUMENT"  },
        { OS_E_UNDEFINED, "Error in Y1: UNDEFINED" },
        { OS_E_INVALID,   "Error in Y1: INVALID"   },
        { OS_E_MEMORY,    "Error in Y1: MEMORY"    },
    };
    for (uint8_t i = 0; i < sizeof(names) / sizeof(names[0]); i++)
    {
        if (((err ^ names[i].code) & OS_E_MASK) == 0) return names[i].name;
    }
    return "Error in Y1";
}

/* ---- Window editor ---- */

/* Let the user change the window and grid size.
 * Works on a copy (val[]) and only saves it when [graph] is pressed
 * and every value makes sense. */
static void window_editor(void)
{
    float val[S_COUNT];
    char entry[ENTRY_MAX + 1];      /* what the user is typing */
    uint8_t len = 0;                /* characters in entry     */
    bool editing = false;           /* is the user typing?     */
    bool has_dot = false;
    uint8_t sel = 0;                /* highlighted row         */
    const char *msg = NULL;         /* error message, if any   */

    val[S_XMIN] = win.x_min;  val[S_XMAX] = win.x_max;  val[S_XSCL] = win.x_scl;
    val[S_YMIN] = win.y_min;  val[S_YMAX] = win.y_max;  val[S_YSCL] = win.y_scl;
    val[S_COLS] = (float)grid_cols;
    val[S_ROWS] = (float)grid_rows;
    entry[0] = '\0';

    for (;;)
    {
        draw_editor(val, sel, editing ? entry : NULL, msg);
        gfx_SwapDraw();

        sk_key_t key = wait_key();
        char c = key_to_char(key);

        /* Typing a character starts a new entry, like TI-OS */
        if (c != 0)
        {
            if (!editing)
            {
                editing = true;
                len = 0;
                has_dot = false;
                entry[0] = '\0';
            }
            msg = NULL;

            if (len >= ENTRY_MAX) continue;
            if (c == '-' && len > 0) continue;   /* minus only at the start */
            if (c == '.' && has_dot) continue;   /* only one decimal point  */
            if (c == '.') has_dot = true;

            entry[len++] = c;
            entry[len] = '\0';
            continue;
        }

        switch (key)
        {
            case sk_Del:
                if (editing && len > 0)
                {
                    len--;
                    if (entry[len] == '.') has_dot = false;
                    entry[len] = '\0';
                }
                break;

            case sk_Clear:
                editing = true;
                len = 0;
                has_dot = false;
                entry[0] = '\0';
                break;

            case sk_Enter:
            case sk_Down:
            case sk_Up:
            case sk_Graph:
                /* Save what was typed into the selected row first */
                if (editing)
                {
                    float v;
                    if (!parse_float(entry, &v))
                    {
                        msg = "Not a number";
                        break;
                    }
                    if (fabsf(v) > VALUE_MAX)
                    {
                        msg = "Value too large";
                        break;
                    }
                    val[sel] = v;
                    editing = false;
                }
                msg = NULL;

                if (key == sk_Up)
                {
                    sel = (sel == 0) ? S_COUNT - 1 : sel - 1;
                }
                else if (key == sk_Graph)
                {
                    msg = check_settings(val);
                    if (msg == NULL)
                    {
                        win.x_min = val[S_XMIN];
                        win.x_max = val[S_XMAX];
                        win.x_scl = val[S_XSCL];
                        win.y_min = val[S_YMIN];
                        win.y_max = val[S_YMAX];
                        win.y_scl = val[S_YSCL];
                        grid_cols = (uint8_t)val[S_COLS];
                        grid_rows = (uint8_t)val[S_ROWS];
                        return;
                    }
                }
                else
                {
                    sel = (sel + 1) % S_COUNT;
                }
                break;

            default:
                break;
        }
    }
}

/* Draw the editor: one row per setting, the selected row highlighted.
 * entry is the text being typed (NULL if not typing). */
static void draw_editor(const float val[], uint8_t sel,
                        const char *entry, const char *msg)
{
    char text[16];

    gfx_SetClipRegion(0, 0, GFX_LCD_WIDTH, GFX_LCD_HEIGHT);
    gfx_FillScreen(COLOR_WHITE);
    draw_status("WINDOW");

    gfx_SetTextScale(2, 2);
    for (uint8_t i = 0; i < S_COUNT; i++)
    {
        int y = STATUS_H + 10 + i * 20;
        uint8_t bg = (i == sel) ? COLOR_SELECT : COLOR_WHITE;

        gfx_SetColor(bg);
        gfx_FillRectangle_NoClip(0, y - 2, GFX_LCD_WIDTH, 20);
        gfx_SetTextFGColor(COLOR_BLACK);
        gfx_SetTextBGColor(bg);
        gfx_SetTextTransparentColor(bg);

        gfx_PrintStringXY(setting_label[i], 8, y);
        if (i == sel && entry != NULL)
        {
            gfx_PrintString(entry);
            gfx_PrintString("_");           /* cursor */
        }
        else
        {
            fmt_float(val[i], text);
            gfx_PrintString(text);
        }
    }

    gfx_SetTextScale(1, 1);
    gfx_SetTextBGColor(COLOR_WHITE);
    gfx_SetTextTransparentColor(COLOR_WHITE);
    if (msg != NULL)
    {
        gfx_SetTextFGColor(COLOR_ERROR);
        gfx_PrintStringXY(msg, 8, 208);
    }
    gfx_SetTextFGColor(COLOR_BLACK);
    gfx_PrintStringXY("[enter] next  [clear] erase  [graph] draw", 8, 226);
}

/* Return an error message if the settings can't be graphed,
 * or NULL if they are fine. */
static const char *check_settings(const float val[])
{
    float cols = val[S_COLS];
    float rows = val[S_ROWS];

    if (val[S_XMIN] >= val[S_XMAX]) return "Xmin must be less than Xmax";
    if (val[S_YMIN] >= val[S_YMAX]) return "Ymin must be less than Ymax";
    if (val[S_XSCL] < 0.0f)         return "Xscl can't be negative";
    if (val[S_YSCL] < 0.0f)         return "Yscl can't be negative";

    if (cols != floorf(cols) || cols < 1.0f || cols > (float)GRID_MAX_COLS)
        return "Cols must be a whole number 1-40";
    if (rows != floorf(rows) || rows < 1.0f || rows > (float)GRID_MAX_ROWS)
        return "Rows must be a whole number 1-30";

    return NULL;
}

/* The character a key types into an entry, or 0 if it types nothing.
 * Both [(-)] and [-] give a minus sign. */
static char key_to_char(sk_key_t key)
{
    switch (key)
    {
        case sk_0: return '0';
        case sk_1: return '1';
        case sk_2: return '2';
        case sk_3: return '3';
        case sk_4: return '4';
        case sk_5: return '5';
        case sk_6: return '6';
        case sk_7: return '7';
        case sk_8: return '8';
        case sk_9: return '9';
        case sk_DecPnt: return '.';
        case sk_Chs:    return '-';
        case sk_Sub:    return '-';
        default:        return 0;
    }
}

/* Read text like "-12.5" into a float.
 * Returns false if the text isn't a number (e.g. "", "-", "."). */
static bool parse_float(const char *s, float *out)
{
    bool negative = false;
    bool any_digit = false;
    bool after_dot = false;
    float value = 0.0f;
    float place = 0.1f;     /* value of the next digit after the dot */

    if (*s == '-')
    {
        negative = true;
        s++;
    }

    for (; *s != '\0'; s++)
    {
        if (*s >= '0' && *s <= '9')
        {
            int digit = *s - '0';
            any_digit = true;
            if (!after_dot)
            {
                value = value * 10.0f + (float)digit;
            }
            else
            {
                value += (float)digit * place;
                place *= 0.1f;
            }
        }
        else if (*s == '.' && !after_dot)
        {
            after_dot = true;
        }
        else
        {
            return false;
        }
    }

    if (!any_digit) return false;
    *out = negative ? -value : value;
    return true;
}

/* Write f as text, rounded to 4 decimal places with no
 * trailing zeros: 10 -> "10", -2.5 -> "-2.5", 0.125 -> "0.125".
 * out needs room for at least 16 characters. */
static void fmt_float(float f, char *out)
{
    bool negative = (f < 0.0f);
    uint32_t whole, frac;
    char digits[12];
    uint8_t n = 0;

    if (negative) f = -f;

    /* Split into whole part and 4 decimal places. They are done
     * separately because a float can't hold f * 10000 exactly
     * when f is large (it only has about 7 significant digits). */
    whole = (uint32_t)f;
    frac  = (uint32_t)((f - (float)whole) * 10000.0f + 0.5f);
    if (frac >= 10000)      /* e.g. 1.99999 rounds up to 2 */
    {
        whole++;
        frac = 0;
    }

    if (negative && (whole != 0 || frac != 0)) *out++ = '-';

    /* Whole part: digits come out backwards, so store then reverse */
    do
    {
        digits[n++] = (char)('0' + whole % 10);
        whole /= 10;
    } while (whole > 0);
    while (n > 0) *out++ = digits[--n];

    /* Fraction part: exactly 4 digits, then drop trailing zeros */
    if (frac != 0)
    {
        char d[4];
        int8_t last = 3;
        for (int8_t i = 3; i >= 0; i--)
        {
            d[i] = (char)('0' + frac % 10);
            frac /= 10;
        }
        while (d[last] == '0') last--;

        *out++ = '.';
        for (int8_t i = 0; i <= last; i++) *out++ = d[i];
    }
    *out = '\0';
}

/* Wait for a key press and return its code */
static sk_key_t wait_key(void)
{
    sk_key_t key;
    while ((key = os_GetCSC()) == 0)
    {
        /* nothing: keep waiting */
    }
    return key;
}
