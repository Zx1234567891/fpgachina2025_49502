#ifndef START_CALC_THREAD_H
#define START_CALC_THREAD_H
#include "xdma.h"
#include "sendimage.h"
#include <QDebug>
class start_calc_thread : public QThread
{
    Q_OBJECT
public:
    start_calc_thread(XDMA *xdma, SendImage *sendImg);
    void run();
    XDMA *xdma;
    SendImage *sendImg;
};

#endif // START_CALC_THREAD_H
