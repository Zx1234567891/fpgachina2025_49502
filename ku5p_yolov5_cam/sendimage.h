#ifndef SENDIMAGE_H
#define SENDIMAGE_H
#include <opencv2/opencv.hpp>
#include <opencv2/highgui.hpp>
#include <vector>
#include <QCoreApplication>
#include <QThread>
#include <QMutex>
#include <QMutexLocker>
class SendImage : public QObject
{
    Q_OBJECT
public:
    SendImage();

    void pushImg();
    void popImg();
    int getImgCnt();

    cv::Mat  capture;
    std::vector<std::vector<cv::Mat>> img_vector;
    cv::Mat img1;
    cv::Mat img2;
    cv::Mat img3;
    cv::Mat img4;
    QMutex mutex;
};

#endif // SENDIMAGE_H
