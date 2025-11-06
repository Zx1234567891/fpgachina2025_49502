#ifndef MAINWINDOW_H
#define MAINWINDOW_H

#include <QMainWindow>
#include "QFileDialog"
#include "xdma.h"
#include "sendimage.h"
#include "event_thread.h"
#include "load_img_thread.h"
#include "start_calc_thread.h"
#include "user_management_dialog.h"
#include <iostream>
#include <fstream>
#include <sstream>
#include <opencv2/opencv.hpp>
#include <opencv2/highgui.hpp>
#include <QTimer>
#include <chrono>
#include <QString>

QT_BEGIN_NAMESPACE
namespace Ui {
class MainWindow;
}
QT_END_NAMESPACE

class MainWindow : public QMainWindow
{
    Q_OBJECT

public:
    MainWindow(QWidget *parent = nullptr);
    ~MainWindow();
    
    void setCurrentUser(const QString &username);

private:
    void updateManageButtonVisibility();

private slots:
    void on_enCamBt_clicked();
    void get_img();
    void get_img_1();
    void nms();
    void on_manageBtn_clicked();

    void on_btnSelectInstruction_clicked();

    void on_btnSelectWeight_clicked();

    void on_doubleSpinBox_conf_valueChanged(double value);
    void on_horizontalSlider_conf_valueChanged(int value);
    void on_doubleSpinBox_iou_valueChanged(double value);
    void on_horizontalSlider_iou_valueChanged(int value);

private:
    Ui::MainWindow *ui;
    QString currentUser;
    QString videoPath;
    XDMA xdma;
    SendImage sendImage;
    event_thread *event0_thread;
    event_thread_1 *event1_thread;
    event_thread_2 *event2_thread;
    int imgHigh = 0;
    int imgWidth = 0;
    char* img;
    uint32_t wr_data;
    uint32_t cam_addr_0;
    uint32_t cam_addr_1;
    QTimer *timer;
    bool collect_flag;
    bool start_flag;
    load_img_thread *load0_img_thread;
    start_calc_thread *start0_calc_thread;
    std::chrono::time_point<std::chrono::high_resolution_clock>  time1;
    std::chrono::time_point<std::chrono::high_resolution_clock>  time2;

    cv::Mat showImg;

    int image_h = 640;
    int image_w = 640;

    int class_num = 20;
    std::string class_name[20] = { "aeroplane","bicycle","bird" ,"boat" ,"bottle" ,"bus" ,"car" ,"cat" ,"chair" ,"cow" ,"diningtable" ,"dog" ,"horse" ,"motorbike" ,"person" ,"pottedplant" ,"sheep" ,"sofa" ,"train" ,"tvmonitor" };
    int channel = (class_num + 5) * 3;

    double nms_zero[3] = { 84,89,99 };
    double nms_scale[3] = { 0.11205127090215683,0.11795272678136826,0.12487365305423737 };

    int h_0 = 20;
    int w_0 = 20;

    int h_1 = 40;
    int w_1 = 40;

    int h_2 = 80;
    int w_2 = 80;

    int nms_total = (h_0 * w_0 + h_1 * w_1 + h_2 * w_2) * 3;

    double conf_thres = 0.25;
    double iou_thres = 0.7;


    int anchor_w[9] = { 10, 16, 33,30,62,59,116,156,373 };
    int anchor_h[9] = { 13,30,23,61,45,119,90,198,326 };

    int zero_point[3] = {};
    double scale[3] = {};


    int stride_h_0 = image_h / h_0;
    int stride_w_0 = image_w / w_0;

    int stride_h_1 = image_h / h_1;
    int stride_w_1 = image_w / w_1;

    int stride_h_2 = image_h / h_2;
    int stride_w_2 = image_w / w_2;

    double anchor_w_0[3] = { anchor_w[6] * 1.0 / stride_w_0, anchor_w[7] * 1.0 / stride_w_0,anchor_w[8] * 1.0 / stride_w_0 };
    double anchor_h_0[3] = { anchor_h[6] * 1.0 / stride_h_0, anchor_h[7] * 1.0 / stride_h_0,anchor_h[8] * 1.0 / stride_h_0 };
    double anchor_w_1[3] = { anchor_w[3] * 1.0 / stride_w_1, anchor_w[4] * 1.0 / stride_w_1,anchor_w[5] * 1.0 / stride_w_1 };
    double anchor_h_1[3] = { anchor_h[3] * 1.0 / stride_h_1, anchor_h[4] * 1.0 / stride_h_1,anchor_h[5] * 1.0 / stride_h_1 };
    double anchor_w_2[3] = { anchor_w[0] * 1.0 / stride_w_2, anchor_w[1] * 1.0 / stride_w_2,anchor_w[2] * 1.0 / stride_w_2 };
    double anchor_h_2[3] = { anchor_h[0] * 1.0 / stride_h_2, anchor_h[1] * 1.0 / stride_h_2,anchor_h[2] * 1.0 / stride_h_2 };

    char* head1;
    char* head2;
    char* head3;

    double *** nms_pipe1_0;
    double *** nms_pipe1_1;
    double *** nms_pipe1_2;

    double *** nms_pipe2_0;
    double *** nms_pipe2_1;
    double *** nms_pipe2_2;

    double** nms_pipe3;
    int* nms_pipe3_cls;
    double*** nms_pipe4;
};
#endif // MAINWINDOW_H
