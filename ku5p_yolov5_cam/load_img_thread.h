#ifndef LOAD_IMG_THREAD_H
#define LOAD_IMG_THREAD_H
#include <QThread>
#include <chrono>
#include <QDebug>
#include "sendimage.h"
class load_img_thread : public QThread
{
    Q_OBJECT

public:
    load_img_thread(SendImage *sendImage);
    SendImage *sendImage;
    void run();
};
#endif // LOAD_IMG_THREAD_H
