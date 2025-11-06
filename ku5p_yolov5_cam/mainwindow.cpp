#include "mainwindow.h"
#include "ui_mainwindow.h"

MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
    , ui(new Ui::MainWindow)
    , currentUser("")
{
    ui->setupUi(this);
    this->setWindowTitle("FlowRISC-npu yolov5 目标检测系统");
    
    // 如果有当前用户，更新窗口标题
    if (!currentUser.isEmpty()) {
        this->setWindowTitle(QString("FlowRISC-npu yolov5 目标检测系统 - 用户: %1").arg(currentUser));
    }
    this->imgHigh = 720;
    this->imgWidth = 1280;
    this->cam_addr_0 = 0x30000000;
    this->cam_addr_1 = 0x31000000;
    img = new char[this->imgHigh * this->imgWidth * 3];
    this->event0_thread = new event_thread(&xdma);

    connect(this->event0_thread, SIGNAL(sig_get_nms()), this, SLOT(nms()));

    this->event1_thread = new event_thread_1(&xdma);

    connect(this->event1_thread, SIGNAL(sig_get_img()), this, SLOT(get_img()));

    this->event2_thread = new event_thread_2(&xdma);

    connect(this->event2_thread, SIGNAL(sig_get_img_1()), this, SLOT(get_img_1()));

    this->load0_img_thread = new load_img_thread(&sendImage);
    this->start0_calc_thread = new start_calc_thread(&xdma, &sendImage);

    // connect(this->timer, SIGNAL(timeout()), this, SLOT(timer_time_out()));
    this->collect_flag = false;
    this->start_flag = false;

    this->ui->showLabel->resize(ui->showLabel->width(), ui->showLabel->height());

    ui->showLabel->setPixmap(QPixmap(":/icon/load.png").scaled(ui->showLabel->size(), Qt::KeepAspectRatio));

    this->xdma.writeUser(0x18, &this->cam_addr_0);
    this->xdma.writeUser(0x1c, &this->cam_addr_1);

    nms_pipe1_0 = new double** [channel];
    for (int i = 0; i < channel; ++i) {
        nms_pipe1_0[i] = new double* [h_0];
        for (int j = 0; j < h_0; ++j) {
            nms_pipe1_0[i][j] = new double[w_0];
        }
    }

    nms_pipe1_1 = new double** [channel];
    for (int i = 0; i < channel; ++i) {
        nms_pipe1_1[i] = new double* [h_1];
        for (int j = 0; j < h_1; ++j) {
            nms_pipe1_1[i][j] = new double[w_1];
        }
    }

    nms_pipe1_2 = new double** [channel];
    for (int i = 0; i < channel; ++i) {
        nms_pipe1_2[i] = new double* [h_2];
        for (int j = 0; j < h_2; ++j) {
            nms_pipe1_2[i][j] = new double[w_2];
        }
    }

    nms_pipe2_0 = new double** [channel];
    for (int i = 0; i < channel; ++i) {
        nms_pipe2_0[i] = new double* [h_0];
        for (int j = 0; j < h_0; ++j) {
            nms_pipe2_0[i][j] = new double[w_0];
        }
    }

    nms_pipe2_1 = new double** [channel];
    for (int i = 0; i < channel; ++i) {
        nms_pipe2_1[i] = new double* [h_1];
        for (int j = 0; j < h_1; ++j) {
            nms_pipe2_1[i][j] = new double[w_1];
        }
    }

    nms_pipe2_2 = new double** [channel];
    for (int i = 0; i < channel; ++i) {
        nms_pipe2_2[i] = new double* [h_2];
        for (int j = 0; j < h_2; ++j) {
            nms_pipe2_2[i][j] = new double[w_2];
        }
    }

    head1 = new char[32000];
    head2 = new char[128000];
    head3 = new char[512000];

    nms_pipe3 = new double* [nms_total];
    nms_pipe3_cls = new int[nms_total];
    for (int i = 0; i < nms_total; ++i) {
        nms_pipe3[i] = new double[5 + 1];
        memset(nms_pipe3[i], 0, sizeof(double) * 6);
    }

    nms_pipe4 = new double** [20];
    for (int i = 0; i < 20; ++i) {
        nms_pipe4[i] = new double* [nms_total];
        for (int j = 0; j < nms_total; j++)
        {
            nms_pipe4[i][j] = new double[5 + 1 + 1];
        }
    }

    connect(ui->doubleSpinBox_conf, SIGNAL(valueChanged(double)), this, SLOT(on_doubleSpinBox_conf_valueChanged(double)));
    connect(ui->horizontalSlider_conf, SIGNAL(valueChanged(int)), this, SLOT(on_horizontalSlider_conf_valueChanged(int)));
    connect(ui->doubleSpinBox_iou, SIGNAL(valueChanged(double)), this, SLOT(on_doubleSpinBox_iou_valueChanged(double)));
    connect(ui->horizontalSlider_iou, SIGNAL(valueChanged(int)), this, SLOT(on_horizontalSlider_iou_valueChanged(int)));
    
    // 初始化用户管理按钮的可见性
    updateManageButtonVisibility();
}

MainWindow::~MainWindow()
{
    delete ui;
}

void MainWindow::on_enCamBt_clicked()
{
    uint32_t data;
    if(this->start_flag){
        ui->showLabel->setPixmap(QPixmap(":/icon/load.png").scaled(ui->showLabel->size(), Qt::KeepAspectRatio));
        data = 0;
    } else {
        data = 1;

        if(!this->event2_thread->isRunning()){
            this->event2_thread->start();
        }

        if(!this->event1_thread->isRunning()){
            this->event1_thread->start();
        }

        if(!this->start0_calc_thread->isRunning()){
            this->start0_calc_thread->start();
        }

        if(!this->event0_thread->isRunning()){
            this->event0_thread->start();
        }



    }
    this->xdma.writeUser(0x14, &data);
    this->start_flag = !this->start_flag;

}

void MainWindow::get_img()
{
    uint32_t wr_data = 1;
    this->xdma.writeUser(0x20, &wr_data);
    this->xdma.readData(this->cam_addr_0, this->img, this->imgHigh * this->imgWidth * 3);
    cv::Mat temp(this->imgHigh, this->imgWidth, CV_8UC3, this->img);
    this->sendImage.capture = temp.clone();
    if(!this->load0_img_thread->isRunning()){
        this->load0_img_thread->start();
    }
    // this->showImg = temp.clone();
    // cv::cvtColor(temp, temp, cv::COLOR_BGR2RGB);
    // QImage disImage_1 = QImage((const unsigned char*)(temp.data), temp.cols, temp.rows, QImage::Format_RGB888);

    // ui->showLabel->setPixmap(QPixmap::fromImage(disImage_1.scaled(ui->showLabel->size(), Qt::KeepAspectRatio)));  // label 显示图像
    this->event1_thread->start();
    // qDebug() << 0;
}

void MainWindow::get_img_1()
{
    uint32_t wr_data = 1;
    this->xdma.writeUser(0x24, &wr_data);
    this->xdma.readData(this->cam_addr_1, this->img, this->imgHigh * this->imgWidth * 3);
    cv::Mat temp(this->imgHigh, this->imgWidth, CV_8UC3, this->img);
    // while(!this->load0_img_thread->isRunning()){
    //     this->sendImage.capture = temp.clone();
    //     this->load0_img_thread->start();
    // }
     this->sendImage.capture = temp.clone();
    if(!this->load0_img_thread->isRunning()){
        this->load0_img_thread->start();
    }
    // this->showImg = temp.clone();
    // cv::cvtColor(temp, temp, cv::COLOR_BGR2RGB);
    // QImage disImage_1 = QImage((const unsigned char*)(temp.data), temp.cols, temp.rows, QImage::Format_RGB888);

    // ui->showLabel->setPixmap(QPixmap::fromImage(disImage_1.scaled(ui->showLabel->size(), Qt::KeepAspectRatio)));  // label 显示图像

    this->event2_thread->start();
    // qDebug() << 1;
}


void MainWindow::on_btnSelectInstruction_clicked()
{
    QString caption = "选择文件";

    // 设置文件过滤器，例如 "所有文件 (*)"
    QString filter = "txt files (*.txt)";

    // 获取用户选择的文件URL
    std::string path = QFileDialog::getOpenFileName(nullptr,
                                                    caption,
                                                    QString("./"),
                                                    filter).toStdString();
    std::ifstream file(path);
    if(file.is_open()){
        std::string line;
        uint32_t data;
        data = 0xffffffff;
        xdma.writeUser(0x0, &data);
        data = 1177;
        xdma.writeUser(0x4, &data);
        while (std::getline(file, line)) {
            // 使用istringstream和hex将16进制字符串转换为数字
            std::istringstream iss(line);
            uint32_t number;
            iss >> std::hex >> number;
            //std::cout << number << std::endl;
            xdma.writeUser(0x8, &number);
        }

        //关闭文件
        file.close();
        qDebug() << "load instruction end";
    }
}


void MainWindow::on_btnSelectWeight_clicked()
{
    std::string srcDirPath = QFileDialog::getExistingDirectory(
                                 this, "choose src Directory",
                                 "./").toStdString();

    std::string weight_path [57];
    int weight_addr[61] = {0};
    for (int i = 0; i < 57; i++)
    {
        weight_path[i] = srcDirPath + "/conv" + std::to_string(i + 1) + "_weight.bin";
    }
    for (int i = 2; i < 61; i++)
    {
        weight_addr[i] = weight_addr[i - 1] + 1048576;
    }

    for (int i = 1; i < 57; i++)
    {
        std::ifstream file(weight_path[i], std::ios::binary);
        if (file.is_open()) {
            qDebug() << weight_path[i];
            file.seekg(0, std::ios::end);
            size_t size = file.tellg();
            file.seekg(0, std::ios::beg);
            char* weight_buffer = new char[size];
            file.read(weight_buffer, size);
            xdma.writeData(weight_addr[i], (BYTE*)weight_buffer, size);
            file.close();
        }
    }
    std::ifstream file(srcDirPath + "/" + "out1_weight.bin", std::ios::binary);
    if (file.is_open()) {
        file.seekg(0, std::ios::end);
        size_t size = file.tellg();
        file.seekg(0, std::ios::beg);
        char* weight_buffer = new char[size];
        file.read(weight_buffer, size);
        xdma.writeData(weight_addr[57], (BYTE*)weight_buffer, size);
        file.close();
    }
    file.open(srcDirPath + "/" + "out2_weight.bin", std::ios::binary);
    if (file.is_open()) {
        file.seekg(0, std::ios::end);
        size_t size = file.tellg();
        file.seekg(0, std::ios::beg);
        char* weight_buffer = new char[size];
        file.read(weight_buffer, size);
        xdma.writeData(weight_addr[58], (BYTE*)weight_buffer, size);
        file.close();
    }
    file.open(srcDirPath + "/" + "out3_weight.bin", std::ios::binary);
    if (file.is_open()) {
        file.seekg(0, std::ios::end);
        size_t size = file.tellg();
        file.seekg(0, std::ios::beg);
        char* weight_buffer = new char[size];
        file.read(weight_buffer, size);
        xdma.writeData(weight_addr[59], (BYTE*)weight_buffer, size);
        file.close();
    }

    file.open(srcDirPath + "/" + "conv1_weight.bin", std::ios::binary);
    if (file.is_open()) {
        file.seekg(0, std::ios::end);
        size_t size = file.tellg();
        file.seekg(0, std::ios::beg);
        char* weight_buffer = new char[size];
        file.read(weight_buffer, size);
        xdma.writeData(weight_addr[60], (BYTE*)weight_buffer, size);
        file.close();
        qDebug() << "load weight end";
    }
}


void MainWindow::nms(){

    time2 = time1;
    time1 = std::chrono::high_resolution_clock::now();
    uint32_t wr_data = 1;
    this->xdma.writeUser(0x10, &wr_data);
    showImg = this->sendImage.img3.clone();
    // std::cout << showImg.cols << " " << showImg.rows << std::endl;
    // std::cout << this->sendImage.img3.cols << " " << this->sendImage.img3.rows << std::endl;
    // std::cout << "nms" << std::endl;
    // if(ui->btnRun->isChecked()){
        // if(!this->start0_calc_thread->isRunning()){
            this->start0_calc_thread->start();
        // }
    // }
    xdma.readData(0x27000000, head1, 32000);
    xdma.readData(0x28000000, head2, 128000);
    xdma.readData(0x29000000, head3, 512000);
    for (int i = 0; i < nms_total; ++i) {
        memset(nms_pipe3[i], 0, sizeof(double) * 6);
    }
    memset(nms_pipe3_cls, 0, sizeof(int) * nms_total);
    int z = 0;
    int t[20] = { 0 };
    for (int i = 0; i < h_0; i++)
    {
        for (int j = 0; j < w_0; j++)
        {
            for (int k = 0; k < 80; k++)
            {
                if (k < 75)
                {
                    // nms_pipe1_0[k][i][j] = ((unsigned int)((unsigned char)(head1[z])) - nms_zero[0] ) * nms_scale[0];
                    nms_pipe1_0[k][i][j] = (static_cast<unsigned int>(static_cast<unsigned char>(head1[z])) - nms_zero[0] ) * nms_scale[0];
                    //nms_pipe1_0[k][i][j] = (head1[z] - nms_zero[0]) * nms_scale[0];
                    z++;
                }
                else
                {
                    z++;
                }
            }
        }
    }
    z = 0;
    for (int i = 0; i < h_1; i++)
    {
        for (int j = 0; j < w_1; j++)
        {
            for (int k = 0; k < 80; k++)
            {
                if (k < 75)
                {
                    //nms_pipe1_1[k][i][j] = (head2[z] - nms_zero[1]) * nms_scale[1];
                    // nms_pipe1_1[k][i][j] = ((unsigned int)((unsigned char)(head2[z])) - nms_zero[1]) * nms_scale[1];
                    nms_pipe1_1[k][i][j] = (static_cast<unsigned int>(static_cast<unsigned char>(head2[z])) - nms_zero[1]) * nms_scale[1];
                    z++;
                }
                else
                {
                    z++;
                }
            }
        }
    }
    z = 0;
    for (int i = 0; i < h_2; i++)
    {
        for (int j = 0; j < w_2; j++)
        {
            for (int k = 0; k < 80; k++)
            {
                if (k < 75)
                {
                    //nms_pipe1_2[k][i][j] = (head3[z] - nms_zero[2]) * nms_scale[2];
                    nms_pipe1_2[k][i][j] = (static_cast<unsigned int>(static_cast<unsigned char>(head3[z])) - nms_zero[2]) * nms_scale[2];
                    z++;
                }
                else
                {
                    z++;
                }
            }
        }
    }

    for (int k = 0; k < 75; k=k+25)
    {
        for (int i = 0; i < h_0; i++)
        {
            for (int j = 0; j < w_0; j++)
            {
                double temp1, temp2, temp3, temp4;
                temp1 = (1.0 / (1 + exp(0 - nms_pipe1_0[k][i][j])) * 2 - 0.5 + j) / w_0; //x
                temp2 = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 1][i][j])) * 2 - 0.5 + i) / h_0; //y
                temp3 = ((1.0 / (1 + exp(0 - nms_pipe1_0[k + 2][i][j])) * 2) * (1.0 / (1 + exp(0 - nms_pipe1_0[k + 2][i][j])) * 2)) * anchor_w_0[k/25] / w_0; //w
                temp4 = ((1.0 / (1 + exp(0 - nms_pipe1_0[k + 3][i][j])) * 2) * (1.0 / (1 + exp(0 - nms_pipe1_0[k + 3][i][j])) * 2)) * anchor_h_0[k/25] / h_0; //h

                nms_pipe2_0[k][i][j] = temp1 - temp3 / 2;
                nms_pipe2_0[k + 1][i][j] = temp2 - temp4 / 2;
                nms_pipe2_0[k + 2][i][j] = temp1 + temp3 / 2;
                nms_pipe2_0[k + 3][i][j] = temp2 + temp4 / 2;
                nms_pipe2_0[k + 4][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 4][i][j]))); //conf
                nms_pipe2_0[k + 5][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 5][i][j]))); //cls
                nms_pipe2_0[k + 6][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 6][i][j]))); //cls
                nms_pipe2_0[k + 7][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 7][i][j]))); //cls
                nms_pipe2_0[k + 8][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 8][i][j]))); //cls
                nms_pipe2_0[k + 9][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 9][i][j]))); //cls
                nms_pipe2_0[k + 10][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 10][i][j]))); //cls
                nms_pipe2_0[k + 11][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 11][i][j]))); //cls
                nms_pipe2_0[k + 12][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 12][i][j]))); //cls
                nms_pipe2_0[k + 13][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 13][i][j]))); //cls
                nms_pipe2_0[k + 14][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 14][i][j]))); //cls
                nms_pipe2_0[k + 15][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 15][i][j]))); //cls
                nms_pipe2_0[k + 16][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 16][i][j]))); //cls
                nms_pipe2_0[k + 17][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 17][i][j]))); //cls
                nms_pipe2_0[k + 18][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 18][i][j]))); //cls
                nms_pipe2_0[k + 19][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 19][i][j]))); //cls
                nms_pipe2_0[k + 20][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 20][i][j]))); //cls
                nms_pipe2_0[k + 21][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 21][i][j]))); //cls
                nms_pipe2_0[k + 22][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 22][i][j]))); //cls
                nms_pipe2_0[k + 23][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 23][i][j]))); //cls
                nms_pipe2_0[k + 24][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_0[k + 24][i][j]))); //cls
            }
        }
    }

    for (int k = 0; k < 75; k = k + 25)
    {
        for (int i = 0; i < h_1; i++)
        {
            for (int j = 0; j < w_1; j++)
            {
                double temp1, temp2, temp3, temp4;

                temp1 = (1.0 / (1 + exp(0 - nms_pipe1_1[k][i][j])) * 2 - 0.5 + j) / w_1; //x
                temp2 = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 1][i][j])) * 2 - 0.5 + i) / h_1; //y
                temp3 = ((1.0 / (1 + exp(0 - nms_pipe1_1[k + 2][i][j])) * 2) * (1.0 / (1 + exp(0 - nms_pipe1_1[k + 2][i][j])) * 2)) * anchor_w_1[k / 25] / w_1; //w
                temp4 = ((1.0 / (1 + exp(0 - nms_pipe1_1[k + 3][i][j])) * 2) * (1.0 / (1 + exp(0 - nms_pipe1_1[k + 3][i][j])) * 2)) * anchor_h_1[k / 25] / h_1; //h
                nms_pipe2_1[k][i][j] = temp1 - temp3 / 2;
                nms_pipe2_1[k + 1][i][j] = temp2 - temp4 / 2;
                nms_pipe2_1[k + 2][i][j] = temp1 + temp3 / 2;
                nms_pipe2_1[k + 3][i][j] = temp2 + temp4 / 2;
                nms_pipe2_1[k + 4][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 4][i][j]))); //conf
                nms_pipe2_1[k + 5][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 5][i][j]))); //cls
                nms_pipe2_1[k + 6][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 6][i][j]))); //cls
                nms_pipe2_1[k + 7][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 7][i][j]))); //cls
                nms_pipe2_1[k + 8][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 8][i][j]))); //cls
                nms_pipe2_1[k + 9][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 9][i][j]))); //cls
                nms_pipe2_1[k + 10][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 10][i][j]))); //cls
                nms_pipe2_1[k + 11][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 11][i][j]))); //cls
                nms_pipe2_1[k + 12][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 12][i][j]))); //cls
                nms_pipe2_1[k + 13][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 13][i][j]))); //cls
                nms_pipe2_1[k + 14][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 14][i][j]))); //cls
                nms_pipe2_1[k + 15][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 15][i][j]))); //cls
                nms_pipe2_1[k + 16][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 16][i][j]))); //cls
                nms_pipe2_1[k + 17][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 17][i][j]))); //cls
                nms_pipe2_1[k + 18][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 18][i][j]))); //cls
                nms_pipe2_1[k + 19][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 19][i][j]))); //cls
                nms_pipe2_1[k + 20][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 20][i][j]))); //cls
                nms_pipe2_1[k + 21][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 21][i][j]))); //cls
                nms_pipe2_1[k + 22][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 22][i][j]))); //cls
                nms_pipe2_1[k + 23][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 23][i][j]))); //cls
                nms_pipe2_1[k + 24][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_1[k + 24][i][j]))); //cls
            }
        }
    }

    for (int k = 0; k < 75; k = k + 25)
    {
        for (int i = 0; i < h_2; i++)
        {
            for (int j = 0; j < w_2; j++)
            {
                double temp1, temp2, temp3, temp4;
                temp1 = (1.0 / (1 + exp(0 - nms_pipe1_2[k][i][j])) * 2 - 0.5 + j) / w_2; //x
                temp2 = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 1][i][j])) * 2 - 0.5 + i) / h_2; //y
                temp3 = ((1.0 / (1 + exp(0 - nms_pipe1_2[k + 2][i][j])) * 2) * (1.0 / (1 + exp(0 - nms_pipe1_2[k + 2][i][j])) * 2)) * anchor_w_2[k / 25] / w_2; //w
                temp4 = ((1.0 / (1 + exp(0 - nms_pipe1_2[k + 3][i][j])) * 2) * (1.0 / (1 + exp(0 - nms_pipe1_2[k + 3][i][j])) * 2)) * anchor_h_2[k / 25] / h_2; //h
                nms_pipe2_2[k][i][j] = temp1 - temp3 / 2;
                nms_pipe2_2[k + 1][i][j] = temp2 - temp4 / 2;
                nms_pipe2_2[k + 2][i][j] = temp1 + temp3 / 2;
                nms_pipe2_2[k + 3][i][j] = temp2 + temp4 / 2;
                nms_pipe2_2[k + 4][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 4][i][j]))); //conf
                nms_pipe2_2[k + 5][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 5][i][j]))); //cls
                nms_pipe2_2[k + 6][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 6][i][j]))); //cls
                nms_pipe2_2[k + 7][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 7][i][j]))); //cls
                nms_pipe2_2[k + 8][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 8][i][j]))); //cls
                nms_pipe2_2[k + 9][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 9][i][j]))); //cls
                nms_pipe2_2[k + 10][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 10][i][j]))); //cls
                nms_pipe2_2[k + 11][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 11][i][j]))); //cls
                nms_pipe2_2[k + 12][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 12][i][j]))); //cls
                nms_pipe2_2[k + 13][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 13][i][j]))); //cls
                nms_pipe2_2[k + 14][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 14][i][j]))); //cls
                nms_pipe2_2[k + 15][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 15][i][j]))); //cls
                nms_pipe2_2[k + 16][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 16][i][j]))); //cls
                nms_pipe2_2[k + 17][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 17][i][j]))); //cls
                nms_pipe2_2[k + 18][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 18][i][j]))); //cls
                nms_pipe2_2[k + 19][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 19][i][j]))); //cls
                nms_pipe2_2[k + 20][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 20][i][j]))); //cls
                nms_pipe2_2[k + 21][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 21][i][j]))); //cls
                nms_pipe2_2[k + 22][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 22][i][j]))); //cls
                nms_pipe2_2[k + 23][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 23][i][j]))); //cls
                nms_pipe2_2[k + 24][i][j] = (1.0 / (1 + exp(0 - nms_pipe1_2[k + 24][i][j]))); //cls
            }
        }
    }
    z = 0;
    // qDebug() << 5;
    for (int k = 0; k < 75; k+=25)
    {
        for (int i = 0; i < h_0; i = i + 1)
        {
            for (int j = 0; j < w_0; j++)
            {
                for (int m = 0; m < 20; m++)
                {
                    if (nms_pipe3[z][5] <= nms_pipe2_0[k + m + 5][i][j])
                    {
                        nms_pipe3[z][0] = nms_pipe2_0[k + 0][i][j];
                        nms_pipe3[z][1] = nms_pipe2_0[k + 1][i][j];
                        nms_pipe3[z][2] = nms_pipe2_0[k + 2][i][j];
                        nms_pipe3[z][3] = nms_pipe2_0[k + 3][i][j];
                        nms_pipe3[z][4] = nms_pipe2_0[k + 4][i][j];
                        nms_pipe3[z][5] = nms_pipe2_0[k + m + 5][i][j];
                        nms_pipe3_cls[z] = m;
                    }
                }
                z++;
            }
        }
    }
    // qDebug() << 7;
    for (int k = 0; k < 75; k += 25)
    {
        for (int i = 0; i < h_1; i = i + 1)
        {
            for (int j = 0; j < w_1; j++)
            {
                for (int m = 0; m < 20; m++)
                {
                    if (nms_pipe3[z][5] <= nms_pipe2_1[k + m + 5][i][j])
                    {
                        nms_pipe3[z][0] = nms_pipe2_1[k + 0][i][j];
                        nms_pipe3[z][1] = nms_pipe2_1[k + 1][i][j];
                        nms_pipe3[z][2] = nms_pipe2_1[k + 2][i][j];
                        nms_pipe3[z][3] = nms_pipe2_1[k + 3][i][j];
                        nms_pipe3[z][4] = nms_pipe2_1[k + 4][i][j];
                        nms_pipe3[z][5] = nms_pipe2_1[k + m + 5][i][j];
                        nms_pipe3_cls[z] = m;
                    }
                }
                z++;
            }
        }
    }
    // qDebug() << 8;
    for (int k = 0; k < 75; k += 25)
    {
        for (int i = 0; i < h_2; i = i + 1)
        {
            for (int j = 0; j < w_2; j++)
            {
                for (int m = 0; m < 20; m++)
                {
                    if (nms_pipe3[z][5] <= nms_pipe2_2[k + m + 5][i][j])
                    {
                        nms_pipe3[z][0] = nms_pipe2_2[k + 0][i][j];
                        nms_pipe3[z][1] = nms_pipe2_2[k + 1][i][j];
                        nms_pipe3[z][2] = nms_pipe2_2[k + 2][i][j];
                        nms_pipe3[z][3] = nms_pipe2_2[k + 3][i][j];
                        nms_pipe3[z][4] = nms_pipe2_2[k + 4][i][j];
                        nms_pipe3[z][5] = nms_pipe2_2[k + m + 5][i][j];
                        nms_pipe3_cls[z] = m;
                    }
                }
                z++;
            }
        }
    }
    // qDebug() << 9;
    for (int i = 0; i < nms_total; i++)
    {
        double k = -1;
        k = nms_pipe3[i][4] * nms_pipe3[i][5];
        // qDebug() << k;
        if (k >= conf_thres)
        {
            nms_pipe4[nms_pipe3_cls[i]][t[nms_pipe3_cls[i]]][0] = nms_pipe3[i][0];
            nms_pipe4[nms_pipe3_cls[i]][t[nms_pipe3_cls[i]]][1] = nms_pipe3[i][1];
            nms_pipe4[nms_pipe3_cls[i]][t[nms_pipe3_cls[i]]][2] = nms_pipe3[i][2];
            nms_pipe4[nms_pipe3_cls[i]][t[nms_pipe3_cls[i]]][3] = nms_pipe3[i][3];
            nms_pipe4[nms_pipe3_cls[i]][t[nms_pipe3_cls[i]]][4] = nms_pipe3[i][4];
            nms_pipe4[nms_pipe3_cls[i]][t[nms_pipe3_cls[i]]][5] = nms_pipe3[i][5];
            nms_pipe4[nms_pipe3_cls[i]][t[nms_pipe3_cls[i]]][6] = 1;
            t[nms_pipe3_cls[i]]++;
        }
    }
    // qDebug() << 10;
    for (int i = 0; i < 20; i++)
    {
        if (t[i] == 0 || t[i] == 1)
        {
            continue;
        }
        for (int j = 0; j < t[i] - 1; j++)
        {
            for (int k = 0; k < t[i] - j - 1; k++)
            {
                if (nms_pipe4[i][j][4] * nms_pipe4[i][j][5] < nms_pipe4[i][k][4] * nms_pipe4[i][k][5])
                {
                    double temp;
                    temp = nms_pipe4[i][j][0];
                    nms_pipe4[i][j][0] = nms_pipe4[i][k][0];
                    nms_pipe4[i][k][0] = temp;

                    temp = nms_pipe4[i][j][1];
                    nms_pipe4[i][j][1] = nms_pipe4[i][k][1];
                    nms_pipe4[i][k][1] = temp;

                    temp = nms_pipe4[i][j][2];
                    nms_pipe4[i][j][2] = nms_pipe4[i][k][2];
                    nms_pipe4[i][k][2] = temp;

                    temp = nms_pipe4[i][j][3];
                    nms_pipe4[i][j][3] = nms_pipe4[i][k][3];
                    nms_pipe4[i][k][3] = temp;

                    temp = nms_pipe4[i][j][4];
                    nms_pipe4[i][j][4] = nms_pipe4[i][k][4];
                    nms_pipe4[i][k][4] = temp;

                    temp = nms_pipe4[i][j][5];
                    nms_pipe4[i][j][5] = nms_pipe4[i][k][5];
                    nms_pipe4[i][k][5] = temp;
                }
            }
        }
    }
    for (int i = 0; i < 20; i++)
    {
        if (t[i] == 0 || t[i] == 1)
        {
            continue;
        }
        z = 0;
        while (z != t[i] - 1)
        {
            if (nms_pipe4[i][z][6])
            {
                for (int k = z + 1; k < t[i]; k++)
                {
                    if (!nms_pipe4[i][k][6])
                    {
                        continue;
                    }
                    if (nms_pipe4[i][z][0] > nms_pipe4[i][k][2] || nms_pipe4[i][z][2] < nms_pipe4[i][k][0] || nms_pipe4[i][z][1] > nms_pipe4[i][k][3] || nms_pipe4[i][z][3] < nms_pipe4[i][k][1])
                    {
                        continue;
                    }
                    double inter_xmin = nms_pipe4[i][z][0] > nms_pipe4[i][k][0] ? nms_pipe4[i][z][0] : nms_pipe4[i][k][0];
                    double inter_ymin = nms_pipe4[i][z][1] > nms_pipe4[i][k][1] ? nms_pipe4[i][z][1] : nms_pipe4[i][k][1];
                    double inter_xmax = nms_pipe4[i][z][2] < nms_pipe4[i][k][2] ? nms_pipe4[i][z][2] : nms_pipe4[i][k][2];
                    double inter_ymax = nms_pipe4[i][z][3] < nms_pipe4[i][k][3] ? nms_pipe4[i][z][3] : nms_pipe4[i][k][3];
                    double inter_area = (inter_xmax - inter_xmin) * (inter_ymax - inter_ymin);
                    double area1 = (nms_pipe4[i][z][2] - nms_pipe4[i][z][0]) * (nms_pipe4[i][z][3] - nms_pipe4[i][z][1]);
                    double area2 = (nms_pipe4[i][k][2] - nms_pipe4[i][k][0]) * (nms_pipe4[i][k][3] - nms_pipe4[i][k][1]);
                    double iou = inter_area / (area1 + area2 - inter_area);
                    if (iou > iou_thres)
                    {
                        nms_pipe4[i][k][6] = 0;
                    }
                }
            }
            z = z + 1;
        }

    }
    // qDebug() << 11;
    // 计算检测到的目标数量
    int detectedCount = 0;
    for (int i = 0; i < 20; i++)
    {
        for (int j = 0; j < t[i]; j++)
        {
            if (nms_pipe4[i][j][6])
            {
                detectedCount++;
                // std::cout << i << " " << nms_pipe4[i][j][0] * image_w << " " << nms_pipe4[i][j][1] * image_h << " " << nms_pipe4[i][j][2] * image_w << " " << nms_pipe4[i][j][3] * image_h << std::endl;
                //std::cout << class_name[i] << " " << nms_pipe4[i][j][0] * 1330 << " " << nms_pipe4[i][j][1] * 1330 << " " << nms_pipe4[i][j][2] * 1330 << " " << nms_pipe4[i][j][3] * 1330 << std::endl;
                int temp1 = nms_pipe4[i][j][0] < 0 ? 0 : int(nms_pipe4[i][j][0] * showImg.cols);
                int temp2 = nms_pipe4[i][j][1] < 0 ? 0 : int(nms_pipe4[i][j][1] * showImg.rows);
                int temp3 = nms_pipe4[i][j][2] * showImg.cols >= showImg.cols ? showImg.cols - 1 : int(nms_pipe4[i][j][2] * showImg.cols);
                int temp4 = nms_pipe4[i][j][3] * showImg.rows >= showImg.rows ? showImg.rows - 1 : int(nms_pipe4[i][j][3] * showImg.rows);
                cv::Rect rect(cv::Point(temp1, temp2), cv::Point(temp3, temp4));
                cv::rectangle(showImg, rect, cv::Scalar(255, 0, 0), 3, 8);
                cv::putText(showImg, class_name[i], cv::Point(temp1, temp2), cv::FONT_HERSHEY_SIMPLEX, 1, cv::Scalar(0, 0, 255), 2, 8);
                // std::cout << temp1 << " " << temp2 << " " << temp3 << " " << temp4 << std::endl;
            }
        }
    }
    
    // 更新检测目标数量标签
    if (ui->label_detect_num) {
        ui->label_detect_num->setText(QString("%1").arg(detectedCount));
    }
    
    // 计算检测用时（微秒转换为毫秒）
    auto duration = std::chrono::duration_cast<std::chrono::microseconds>(time1 - time2).count();
    double durationMs = duration / 1000.0;  // 转换为毫秒
    
    // 更新检测用时标签
    if (ui->label_speed) {
        ui->label_speed->setText(QString("%1").arg(durationMs, 0, 'f', 2));
    }
    
    // 在图像上显示FPS
    cv::putText(showImg, std::to_string(1000000 / duration), cv::Point(0, 20), cv::FONT_HERSHEY_SIMPLEX, 1, cv::Scalar(0, 0, 255), 2, 8);
    cv::cvtColor(showImg, showImg, cv::COLOR_BGR2RGB);
    QImage disImage_1 = QImage((const unsigned char*)(showImg.data), showImg.cols, showImg.rows, QImage::Format_RGB888);

    ui->showLabel->setPixmap(QPixmap::fromImage(disImage_1.scaled(ui->showLabel->size(), Qt::KeepAspectRatio)));  // label 显示图像
    // qDebug() << 13;
    // cv::imshow("img", showImg);
    // cv::waitKey(1);
    this->event0_thread->start();
    // qDebug() << 14;

}

void MainWindow::on_doubleSpinBox_conf_valueChanged(double value)
{
    int sliderValue = static_cast<int>(value * 100);
    ui->horizontalSlider_conf->blockSignals(true);
    ui->horizontalSlider_conf->setValue(sliderValue);
    ui->horizontalSlider_conf->blockSignals(false);

    conf_thres = value;
}

void MainWindow::on_horizontalSlider_conf_valueChanged(int value)
{
    double spinBoxValue = value / 100.0;
    ui->doubleSpinBox_conf->blockSignals(true);
    ui->doubleSpinBox_conf->setValue(spinBoxValue);
    ui->doubleSpinBox_conf->blockSignals(false);

    conf_thres = spinBoxValue;
}

void MainWindow::on_doubleSpinBox_iou_valueChanged(double value)
{
    int sliderValue = static_cast<int>(value * 100);
    ui->horizontalSlider_iou->blockSignals(true);
    ui->horizontalSlider_iou->setValue(sliderValue);
    ui->horizontalSlider_iou->blockSignals(false);

    iou_thres = value;
}

void MainWindow::on_horizontalSlider_iou_valueChanged(int value)
{
    double spinBoxValue = value / 100.0;
    ui->doubleSpinBox_iou->blockSignals(true);
    ui->doubleSpinBox_iou->setValue(spinBoxValue);
    ui->doubleSpinBox_iou->blockSignals(false);

    iou_thres = spinBoxValue;
}

void MainWindow::setCurrentUser(const QString &username)
{
    currentUser = username;
    if (!currentUser.isEmpty()) {
        this->setWindowTitle(QString("FlowRISC-npu yolov5 目标检测系统 - 用户: %1").arg(currentUser));
    }
    updateManageButtonVisibility();
}

void MainWindow::updateManageButtonVisibility()
{
    // 只有当用户名是"admin"时才显示用户管理按钮
    if (ui->manageBtn) {
        ui->manageBtn->setVisible(currentUser == "admin");
    }
}

void MainWindow::on_manageBtn_clicked()
{
    UserManagementDialog *userDialog = new UserManagementDialog(this);
    userDialog->exec();
    delete userDialog;
}



