/********************************************************************************
** Form generated from reading UI file 'mainwindow.ui'
**
** Created by: Qt User Interface Compiler version 6.8.3
**
** WARNING! All changes made in this file will be lost when recompiling UI file!
********************************************************************************/

#ifndef UI_MAINWINDOW_H
#define UI_MAINWINDOW_H

#include <QtCore/QVariant>
#include <QtGui/QIcon>
#include <QtWidgets/QApplication>
#include <QtWidgets/QCheckBox>
#include <QtWidgets/QDoubleSpinBox>
#include <QtWidgets/QFrame>
#include <QtWidgets/QGridLayout>
#include <QtWidgets/QGroupBox>
#include <QtWidgets/QLabel>
#include <QtWidgets/QMainWindow>
#include <QtWidgets/QProgressBar>
#include <QtWidgets/QPushButton>
#include <QtWidgets/QSlider>
#include <QtWidgets/QTextBrowser>
#include <QtWidgets/QWidget>

QT_BEGIN_NAMESPACE

class Ui_MainWindow
{
public:
    QWidget *centralwidget;
    QWidget *gridLayoutWidget_7;
    QGridLayout *gridLayout_7;
    QPushButton *pushButton_stop;
    QProgressBar *progressBar;
    QPushButton *pushButton_bofang;
    QFrame *titleFrame;
    QLabel *label_title;
    QPushButton *manageBtn;
    QFrame *frame_result_box;
    QLabel *showLabel;
    QFrame *frame_left;
    QFrame *frame_weights;
    QPushButton *btnSelectWeight;
    QLabel *label;
    QFrame *frame_weights_2;
    QPushButton *btnSelectInstruction;
    QLabel *label_4;
    QFrame *frame_weights_4;
    QPushButton *enCamBt;
    QLabel *label_8;
    QGroupBox *groupBox;
    QDoubleSpinBox *doubleSpinBox_conf;
    QSlider *horizontalSlider_conf;
    QGroupBox *groupBox_2;
    QSlider *horizontalSlider_iou;
    QDoubleSpinBox *doubleSpinBox_iou;
    QFrame *frame_is_save_box;
    QCheckBox *checkBox_isSave;
    QLabel *label_isSava;
    QFrame *frame;
    QPushButton *Button_logo;
    QLabel *label_2;
    QFrame *frame_result_box_2;
    QFrame *frame_6;
    QLabel *label_detect_num;
    QLabel *label_speed_3;
    QFrame *frame_2;
    QLabel *label_speed;
    QLabel *label_speed_4;
    QTextBrowser *result_info;
    QFrame *frame_raw_box;
    QLabel *label_raw;

    void setupUi(QMainWindow *MainWindow)
    {
        if (MainWindow->objectName().isEmpty())
            MainWindow->setObjectName("MainWindow");
        MainWindow->resize(1395, 707);
        MainWindow->setMinimumSize(QSize(1395, 707));
        MainWindow->setMaximumSize(QSize(1395, 707));
        QFont font;
        font.setPointSize(6);
        MainWindow->setFont(font);
        QIcon icon;
        icon.addFile(QString::fromUtf8(":/icon/LOGO.png"), QSize(), QIcon::Mode::Normal, QIcon::State::Off);
        MainWindow->setWindowIcon(icon);
        MainWindow->setStyleSheet(QString::fromUtf8("#mainWindow{border:none;}"));
        centralwidget = new QWidget(MainWindow);
        centralwidget->setObjectName("centralwidget");
        centralwidget->setStyleSheet(QString::fromUtf8("#centralwidget{background:#A6C8E5;}\n"
""));
        gridLayoutWidget_7 = new QWidget(centralwidget);
        gridLayoutWidget_7->setObjectName("gridLayoutWidget_7");
        gridLayoutWidget_7->setGeometry(QRect(250, 660, 851, 34));
        gridLayout_7 = new QGridLayout(gridLayoutWidget_7);
        gridLayout_7->setObjectName("gridLayout_7");
        gridLayout_7->setContentsMargins(0, 0, 0, 0);
        pushButton_stop = new QPushButton(gridLayoutWidget_7);
        pushButton_stop->setObjectName("pushButton_stop");
        pushButton_stop->setMinimumSize(QSize(32, 32));
        pushButton_stop->setCursor(QCursor(Qt::CursorShape::PointingHandCursor));
        pushButton_stop->setStyleSheet(QString::fromUtf8("border: none"));
        QIcon icon1;
        icon1.addFile(QString::fromUtf8(":/icon/stop-circle.svg"), QSize(), QIcon::Mode::Normal, QIcon::State::Off);
        pushButton_stop->setIcon(icon1);
        pushButton_stop->setIconSize(QSize(28, 28));

        gridLayout_7->addWidget(pushButton_stop, 0, 2, 1, 1);

        progressBar = new QProgressBar(gridLayoutWidget_7);
        progressBar->setObjectName("progressBar");
        progressBar->setEnabled(true);
        QPalette palette;
        QBrush brush(QColor(142, 197, 252, 255));
        brush.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::WindowText, brush);
        QBrush brush1(QColor(215, 215, 215, 100));
        brush1.setStyle(Qt::SolidPattern);
        palette.setBrush(QPalette::Active, QPalette::Button, brush1);
        palette.setBrush(QPalette::Active, QPalette::Text, brush);
        palette.setBrush(QPalette::Active, QPalette::ButtonText, brush);
        palette.setBrush(QPalette::Active, QPalette::Base, brush1);
        palette.setBrush(QPalette::Active, QPalette::Window, brush1);
        QBrush brush2(QColor(142, 197, 252, 128));
        brush2.setStyle(Qt::SolidPattern);
#if QT_VERSION >= QT_VERSION_CHECK(5, 12, 0)
        palette.setBrush(QPalette::Active, QPalette::PlaceholderText, brush2);
#endif
        palette.setBrush(QPalette::Inactive, QPalette::WindowText, brush);
        palette.setBrush(QPalette::Inactive, QPalette::Button, brush1);
        palette.setBrush(QPalette::Inactive, QPalette::Text, brush);
        palette.setBrush(QPalette::Inactive, QPalette::ButtonText, brush);
        palette.setBrush(QPalette::Inactive, QPalette::Base, brush1);
        palette.setBrush(QPalette::Inactive, QPalette::Window, brush1);
#if QT_VERSION >= QT_VERSION_CHECK(5, 12, 0)
        palette.setBrush(QPalette::Inactive, QPalette::PlaceholderText, brush2);
#endif
        palette.setBrush(QPalette::Disabled, QPalette::WindowText, brush);
        palette.setBrush(QPalette::Disabled, QPalette::Button, brush1);
        palette.setBrush(QPalette::Disabled, QPalette::Text, brush);
        palette.setBrush(QPalette::Disabled, QPalette::ButtonText, brush);
        palette.setBrush(QPalette::Disabled, QPalette::Base, brush1);
        palette.setBrush(QPalette::Disabled, QPalette::Window, brush1);
#if QT_VERSION >= QT_VERSION_CHECK(5, 12, 0)
        palette.setBrush(QPalette::Disabled, QPalette::PlaceholderText, brush2);
#endif
        progressBar->setPalette(palette);
        progressBar->setStyleSheet(QString::fromUtf8("\n"
"QProgressBar{ \n"
"height:2px;\n"
"color: #8EC5FC; \n"
"text-align:center; \n"
"border:2px solid rgb(255, 255, 255);\n"
"border-radius: 5px; \n"
"background-color: rgba(215, 215, 215,100);\n"
"} \n"
"\n"
"QProgressBar:chunk{ \n"
"border-radius:3px; \n"
"background:  #6BABFA;\n"
"border-radius: 7px;\n"
"}"));
        progressBar->setValue(0);

        gridLayout_7->addWidget(progressBar, 0, 1, 1, 1);

        pushButton_bofang = new QPushButton(gridLayoutWidget_7);
        pushButton_bofang->setObjectName("pushButton_bofang");
        pushButton_bofang->setMinimumSize(QSize(32, 32));
        pushButton_bofang->setCursor(QCursor(Qt::CursorShape::PointingHandCursor));
        pushButton_bofang->setStyleSheet(QString::fromUtf8("border: none"));
        QIcon icon2;
        icon2.addFile(QString::fromUtf8(":/icon/play-circle.svg"), QSize(), QIcon::Mode::Normal, QIcon::State::Off);
        pushButton_bofang->setIcon(icon2);
        pushButton_bofang->setIconSize(QSize(28, 28));

        gridLayout_7->addWidget(pushButton_bofang, 0, 0, 1, 1);

        titleFrame = new QFrame(centralwidget);
        titleFrame->setObjectName("titleFrame");
        titleFrame->setGeometry(QRect(240, 0, 1161, 71));
        titleFrame->setStyleSheet(QString::fromUtf8("QFrame#titleFrame{color:white;\n"
"background:#4A5966;\n"
"border-bottom:1px solid white;}"));
        label_title = new QLabel(titleFrame);
        label_title->setObjectName("label_title");
        label_title->setGeometry(QRect(0, 0, 1161, 71));
        QFont font1;
        font1.setFamilies({QString::fromUtf8("\351\230\277\351\207\214\345\267\264\345\267\264\346\231\256\346\203\240\344\275\223 Medium")});
        font1.setPointSize(22);
        label_title->setFont(font1);
        label_title->setStyleSheet(QString::fromUtf8("color:white;\n"
"background:#2ea9ff;"));
        label_title->setTextFormat(Qt::TextFormat::AutoText);
        label_title->setAlignment(Qt::AlignmentFlag::AlignCenter);
        manageBtn = new QPushButton(titleFrame);
        manageBtn->setObjectName("manageBtn");
        manageBtn->setGeometry(QRect(1050, 30, 75, 23));
        manageBtn->setStyleSheet(QString::fromUtf8("background: #323c45;\n"
"color: #FFFFFF;"));
        frame_result_box = new QFrame(centralwidget);
        frame_result_box->setObjectName("frame_result_box");
        frame_result_box->setGeometry(QRect(250, 80, 851, 571));
        frame_result_box->setStyleSheet(QString::fromUtf8("QFrame#frame_result_box{\n"
"border:2px solid white;\n"
"}"));
        frame_result_box->setFrameShape(QFrame::Shape::StyledPanel);
        frame_result_box->setFrameShadow(QFrame::Shadow::Raised);
        showLabel = new QLabel(frame_result_box);
        showLabel->setObjectName("showLabel");
        showLabel->setGeometry(QRect(2, 2, 846, 566));
        showLabel->setStyleSheet(QString::fromUtf8("background:white;"));
        showLabel->setPixmap(QPixmap(QString::fromUtf8(":/icon/load.png")));
        showLabel->setScaledContents(false);
        showLabel->setAlignment(Qt::AlignmentFlag::AlignCenter);
        frame_left = new QFrame(centralwidget);
        frame_left->setObjectName("frame_left");
        frame_left->setGeometry(QRect(0, 0, 241, 711));
        frame_left->setStyleSheet(QString::fromUtf8("background:#323c45;"));
        frame_left->setFrameShape(QFrame::Shape::StyledPanel);
        frame_left->setFrameShadow(QFrame::Shadow::Raised);
        frame_weights = new QFrame(frame_left);
        frame_weights->setObjectName("frame_weights");
        frame_weights->setGeometry(QRect(0, 100, 241, 51));
        frame_weights->setStyleSheet(QString::fromUtf8("color:white;"));
        frame_weights->setFrameShape(QFrame::Shape::StyledPanel);
        frame_weights->setFrameShadow(QFrame::Shadow::Raised);
        btnSelectWeight = new QPushButton(frame_weights);
        btnSelectWeight->setObjectName("btnSelectWeight");
        btnSelectWeight->setGeometry(QRect(20, 10, 41, 31));
        btnSelectWeight->setCursor(QCursor(Qt::CursorShape::PointingHandCursor));
        btnSelectWeight->setStyleSheet(QString::fromUtf8("border: none"));
        QIcon icon3;
        icon3.addFile(QString::fromUtf8(":/icon/codesandbox.svg"), QSize(), QIcon::Mode::Normal, QIcon::State::Off);
        btnSelectWeight->setIcon(icon3);
        btnSelectWeight->setIconSize(QSize(32, 32));
        label = new QLabel(frame_weights);
        label->setObjectName("label");
        label->setGeometry(QRect(60, 10, 121, 31));
        QFont font2;
        font2.setFamilies({QString::fromUtf8("\351\230\277\351\207\214\345\267\264\345\267\264\346\231\256\346\203\240\344\275\223")});
        font2.setPointSize(15);
        font2.setBold(true);
        font2.setHintingPreference(QFont::PreferFullHinting);
        label->setFont(font2);
        label->setStyleSheet(QString::fromUtf8("background:none;\n"
"border:none;\n"
"color:#A6C8E5"));
        label->setAlignment(Qt::AlignmentFlag::AlignCenter);
        frame_weights_2 = new QFrame(frame_left);
        frame_weights_2->setObjectName("frame_weights_2");
        frame_weights_2->setGeometry(QRect(0, 160, 241, 51));
        frame_weights_2->setStyleSheet(QString::fromUtf8("color:white;"));
        frame_weights_2->setFrameShape(QFrame::Shape::StyledPanel);
        frame_weights_2->setFrameShadow(QFrame::Shadow::Raised);
        btnSelectInstruction = new QPushButton(frame_weights_2);
        btnSelectInstruction->setObjectName("btnSelectInstruction");
        btnSelectInstruction->setGeometry(QRect(20, 10, 41, 31));
        btnSelectInstruction->setCursor(QCursor(Qt::CursorShape::PointingHandCursor));
        btnSelectInstruction->setStyleSheet(QString::fromUtf8("border: none"));
        btnSelectInstruction->setIcon(icon3);
        btnSelectInstruction->setIconSize(QSize(32, 32));
        label_4 = new QLabel(frame_weights_2);
        label_4->setObjectName("label_4");
        label_4->setGeometry(QRect(60, 10, 121, 31));
        label_4->setFont(font2);
        label_4->setStyleSheet(QString::fromUtf8("background:none;\n"
"border:none;\n"
"color:#A6C8E5"));
        label_4->setAlignment(Qt::AlignmentFlag::AlignCenter);
        frame_weights_4 = new QFrame(frame_left);
        frame_weights_4->setObjectName("frame_weights_4");
        frame_weights_4->setGeometry(QRect(0, 220, 241, 51));
        frame_weights_4->setStyleSheet(QString::fromUtf8("color:white;"));
        frame_weights_4->setFrameShape(QFrame::Shape::StyledPanel);
        frame_weights_4->setFrameShadow(QFrame::Shadow::Raised);
        enCamBt = new QPushButton(frame_weights_4);
        enCamBt->setObjectName("enCamBt");
        enCamBt->setGeometry(QRect(20, 10, 41, 31));
        enCamBt->setCursor(QCursor(Qt::CursorShape::PointingHandCursor));
        enCamBt->setStyleSheet(QString::fromUtf8("border: none"));
        QIcon icon4;
        icon4.addFile(QString::fromUtf8(":/icon/video.svg"), QSize(), QIcon::Mode::Normal, QIcon::State::Off);
        enCamBt->setIcon(icon4);
        enCamBt->setIconSize(QSize(32, 32));
        label_8 = new QLabel(frame_weights_4);
        label_8->setObjectName("label_8");
        label_8->setGeometry(QRect(60, 10, 171, 31));
        label_8->setFont(font2);
        label_8->setStyleSheet(QString::fromUtf8("background:none;\n"
"border:none;color:#A6C8E5"));
        label_8->setAlignment(Qt::AlignmentFlag::AlignCenter);
        groupBox = new QGroupBox(frame_left);
        groupBox->setObjectName("groupBox");
        groupBox->setGeometry(QRect(10, 430, 221, 71));
        QFont font3;
        font3.setPointSize(14);
        groupBox->setFont(font3);
        groupBox->setStyleSheet(QString::fromUtf8("color:white;"));
        doubleSpinBox_conf = new QDoubleSpinBox(groupBox);
        doubleSpinBox_conf->setObjectName("doubleSpinBox_conf");
        doubleSpinBox_conf->setGeometry(QRect(10, 30, 71, 21));
        doubleSpinBox_conf->setStyleSheet(QString::fromUtf8("background:none;color:black;"));
        doubleSpinBox_conf->setMaximum(1.000000000000000);
        doubleSpinBox_conf->setSingleStep(0.010000000000000);
        doubleSpinBox_conf->setValue(0.250000000000000);
        horizontalSlider_conf = new QSlider(groupBox);
        horizontalSlider_conf->setObjectName("horizontalSlider_conf");
        horizontalSlider_conf->setGeometry(QRect(100, 30, 111, 22));
        horizontalSlider_conf->setStyleSheet(QString::fromUtf8("QSlider::groove:horizontal {\n"
"            border: none;\n"
"            height: 5px;\n"
"            background-color: lightgray;\n"
"		 border-radius: 5px;\n"
"        }\n"
"\n"
"        QSlider::handle:horizontal {\n"
"            background-color: #2f77cb;\n"
"            width: 8px;\n"
"            margin: -9px 0px -9px 0px;\n"
"            border-radius: 4px;\n"
"        }\n"
"\n"
"        QSlider::sub-page:horizontal {\n"
"            background-color: #4898ec;\n"
"border-radius: 5px;\n"
"        }\n"
"\n"
"\n"
""));
        horizontalSlider_conf->setMaximum(100);
        horizontalSlider_conf->setPageStep(10);
        horizontalSlider_conf->setValue(25);
        horizontalSlider_conf->setSliderPosition(25);
        horizontalSlider_conf->setOrientation(Qt::Orientation::Horizontal);
        groupBox_2 = new QGroupBox(frame_left);
        groupBox_2->setObjectName("groupBox_2");
        groupBox_2->setGeometry(QRect(10, 520, 221, 71));
        QFont font4;
        font4.setPointSize(12);
        groupBox_2->setFont(font4);
        groupBox_2->setStyleSheet(QString::fromUtf8("color:white;"));
        horizontalSlider_iou = new QSlider(groupBox_2);
        horizontalSlider_iou->setObjectName("horizontalSlider_iou");
        horizontalSlider_iou->setGeometry(QRect(100, 30, 111, 22));
        horizontalSlider_iou->setStyleSheet(QString::fromUtf8("QSlider::groove:horizontal {\n"
"            border: none;\n"
"            height: 5px;\n"
"            background-color: lightgray;\n"
"		 border-radius: 5px;\n"
"        }\n"
"\n"
"        QSlider::handle:horizontal {\n"
"            background-color: #2f77cb;\n"
"            width: 8px;\n"
"            margin: -9px 0px -9px 0px;\n"
"            border-radius: 4px;\n"
"        }\n"
"\n"
"        QSlider::sub-page:horizontal {\n"
"            background-color: #4898ec;\n"
"border-radius: 5px;\n"
"        }\n"
"\n"
"\n"
""));
        horizontalSlider_iou->setMaximum(100);
        horizontalSlider_iou->setPageStep(10);
        horizontalSlider_iou->setValue(70);
        horizontalSlider_iou->setSliderPosition(70);
        horizontalSlider_iou->setOrientation(Qt::Orientation::Horizontal);
        doubleSpinBox_iou = new QDoubleSpinBox(groupBox_2);
        doubleSpinBox_iou->setObjectName("doubleSpinBox_iou");
        doubleSpinBox_iou->setGeometry(QRect(10, 30, 71, 21));
        doubleSpinBox_iou->setStyleSheet(QString::fromUtf8("background:none;color:black;"));
        doubleSpinBox_iou->setMaximum(1.000000000000000);
        doubleSpinBox_iou->setSingleStep(0.010000000000000);
        doubleSpinBox_iou->setValue(0.700000000000000);
        frame_is_save_box = new QFrame(frame_left);
        frame_is_save_box->setObjectName("frame_is_save_box");
        frame_is_save_box->setEnabled(true);
        frame_is_save_box->setGeometry(QRect(10, 620, 221, 61));
        frame_is_save_box->setStyleSheet(QString::fromUtf8("QFrame#frame_is_save_box{\n"
"\n"
"background:#2ea9ff;}"));
        frame_is_save_box->setFrameShape(QFrame::Shape::StyledPanel);
        frame_is_save_box->setFrameShadow(QFrame::Shadow::Raised);
        checkBox_isSave = new QCheckBox(frame_is_save_box);
        checkBox_isSave->setObjectName("checkBox_isSave");
        checkBox_isSave->setGeometry(QRect(160, 20, 31, 21));
        QFont font5;
        font5.setPointSize(16);
        checkBox_isSave->setFont(font5);
        checkBox_isSave->setCursor(QCursor(Qt::CursorShape::PointingHandCursor));
        checkBox_isSave->setStyleSheet(QString::fromUtf8("background:none;"));
        checkBox_isSave->setIconSize(QSize(40, 40));
        label_isSava = new QLabel(frame_is_save_box);
        label_isSava->setObjectName("label_isSava");
        label_isSava->setGeometry(QRect(10, 20, 141, 21));
        QFont font6;
        font6.setFamilies({QString::fromUtf8("\351\230\277\351\207\214\345\267\264\345\267\264\346\231\256\346\203\240\344\275\223")});
        font6.setPointSize(16);
        font6.setBold(true);
        label_isSava->setFont(font6);
        label_isSava->setStyleSheet(QString::fromUtf8("color:white;background:none;"));
        frame = new QFrame(frame_left);
        frame->setObjectName("frame");
        frame->setGeometry(QRect(0, 0, 241, 71));
        frame->setStyleSheet(QString::fromUtf8("border-bottom:1px solid white;"));
        frame->setFrameShape(QFrame::Shape::StyledPanel);
        frame->setFrameShadow(QFrame::Shadow::Raised);
        Button_logo = new QPushButton(frame);
        Button_logo->setObjectName("Button_logo");
        Button_logo->setGeometry(QRect(20, 10, 51, 51));
        Button_logo->setCursor(QCursor(Qt::CursorShape::PointingHandCursor));
        Button_logo->setStyleSheet(QString::fromUtf8("border: none"));
        Button_logo->setIcon(icon);
        Button_logo->setIconSize(QSize(50, 50));
        label_2 = new QLabel(frame);
        label_2->setObjectName("label_2");
        label_2->setGeometry(QRect(90, 20, 141, 31));
        QFont font7;
        font7.setPointSize(20);
        font7.setBold(true);
        label_2->setFont(font7);
        label_2->setStyleSheet(QString::fromUtf8("color:white;border:none;"));
        frame_result_box_2 = new QFrame(centralwidget);
        frame_result_box_2->setObjectName("frame_result_box_2");
        frame_result_box_2->setGeometry(QRect(1110, 250, 271, 441));
        frame_result_box_2->setStyleSheet(QString::fromUtf8("QFrame#frame_result_box_2{\n"
"border:1px solid white;\n"
"border-top-left-radius: 8px;\n"
"border-top-right-radius: 8;\n"
"border-bottom-left-radius: 0;\n"
"border-bottom-right-radius: 0px;}"));
        frame_result_box_2->setFrameShape(QFrame::Shape::StyledPanel);
        frame_result_box_2->setFrameShadow(QFrame::Shadow::Raised);
        frame_6 = new QFrame(frame_result_box_2);
        frame_6->setObjectName("frame_6");
        frame_6->setGeometry(QRect(10, 10, 251, 51));
        frame_6->setFrameShape(QFrame::Shape::StyledPanel);
        frame_6->setFrameShadow(QFrame::Shadow::Raised);
        label_detect_num = new QLabel(frame_6);
        label_detect_num->setObjectName("label_detect_num");
        label_detect_num->setGeometry(QRect(170, 0, 81, 51));
        QFont font8;
        font8.setFamilies({QString::fromUtf8("\351\230\277\351\207\214\345\267\264\345\267\264\346\231\256\346\203\240\344\275\223")});
        font8.setPointSize(20);
        font8.setStyleStrategy(QFont::PreferDefault);
        label_detect_num->setFont(font8);
        label_detect_num->setLayoutDirection(Qt::LayoutDirection::RightToLeft);
        label_detect_num->setAutoFillBackground(false);
        label_detect_num->setStyleSheet(QString::fromUtf8("background:#6882FA;\n"
"color:black;\n"
"padding-left:5px;"));
        label_detect_num->setTextFormat(Qt::TextFormat::RichText);
        label_detect_num->setAlignment(Qt::AlignmentFlag::AlignCenter);
        label_detect_num->setIndent(-1);
        label_speed_3 = new QLabel(frame_6);
        label_speed_3->setObjectName("label_speed_3");
        label_speed_3->setGeometry(QRect(0, 0, 171, 51));
        QFont font9;
        font9.setFamilies({QString::fromUtf8("\351\230\277\351\207\214\345\267\264\345\267\264\346\231\256\346\203\240\344\275\223")});
        font9.setPointSize(16);
        font9.setStyleStrategy(QFont::PreferDefault);
        label_speed_3->setFont(font9);
        label_speed_3->setLayoutDirection(Qt::LayoutDirection::LeftToRight);
        label_speed_3->setAutoFillBackground(false);
        label_speed_3->setStyleSheet(QString::fromUtf8("background:#2ea9ff;\n"
"color:white;\n"
"padding-left:5px;"));
        label_speed_3->setIndent(-1);
        frame_2 = new QFrame(frame_result_box_2);
        frame_2->setObjectName("frame_2");
        frame_2->setGeometry(QRect(10, 70, 261, 51));
        frame_2->setFrameShape(QFrame::Shape::StyledPanel);
        frame_2->setFrameShadow(QFrame::Shadow::Raised);
        label_speed = new QLabel(frame_2);
        label_speed->setObjectName("label_speed");
        label_speed->setGeometry(QRect(150, 0, 101, 51));
        QFont font10;
        font10.setFamilies({QString::fromUtf8("\351\230\277\351\207\214\345\267\264\345\267\264\346\231\256\346\203\240\344\275\223")});
        font10.setPointSize(15);
        font10.setStyleStrategy(QFont::PreferDefault);
        label_speed->setFont(font10);
        label_speed->setLayoutDirection(Qt::LayoutDirection::LeftToRight);
        label_speed->setAutoFillBackground(false);
        label_speed->setStyleSheet(QString::fromUtf8("background:#6882FA;\n"
"color:black;"));
        label_speed->setAlignment(Qt::AlignmentFlag::AlignCenter);
        label_speed->setIndent(-1);
        label_speed_4 = new QLabel(frame_2);
        label_speed_4->setObjectName("label_speed_4");
        label_speed_4->setGeometry(QRect(0, 0, 151, 51));
        label_speed_4->setFont(font9);
        label_speed_4->setLayoutDirection(Qt::LayoutDirection::LeftToRight);
        label_speed_4->setAutoFillBackground(false);
        label_speed_4->setStyleSheet(QString::fromUtf8("background:#2ea9ff;\n"
"color:white;\n"
"padding-left:5px;"));
        label_speed_4->setIndent(-1);
        result_info = new QTextBrowser(frame_result_box_2);
        result_info->setObjectName("result_info");
        result_info->setGeometry(QRect(5, 130, 261, 301));
        QFont font11;
        font11.setFamilies({QString::fromUtf8("\351\230\277\351\207\214\345\267\264\345\267\264\346\231\256\346\203\240\344\275\223")});
        font11.setPointSize(12);
        result_info->setFont(font11);
        result_info->setStyleSheet(QString::fromUtf8("background:#e8e8e8;\n"
"color:black;\n"
"border:none;\n"
"border-radius:5px"));
        frame_raw_box = new QFrame(centralwidget);
        frame_raw_box->setObjectName("frame_raw_box");
        frame_raw_box->setGeometry(QRect(1110, 80, 271, 161));
        QSizePolicy sizePolicy(QSizePolicy::Policy::Expanding, QSizePolicy::Policy::Expanding);
        sizePolicy.setHorizontalStretch(0);
        sizePolicy.setVerticalStretch(0);
        sizePolicy.setHeightForWidth(frame_raw_box->sizePolicy().hasHeightForWidth());
        frame_raw_box->setSizePolicy(sizePolicy);
        frame_raw_box->setContextMenuPolicy(Qt::ContextMenuPolicy::ActionsContextMenu);
        frame_raw_box->setLayoutDirection(Qt::LayoutDirection::LeftToRight);
        frame_raw_box->setAutoFillBackground(false);
        frame_raw_box->setStyleSheet(QString::fromUtf8("QFrame#frame_raw_box{\n"
"border:2px solid white;\n"
"background:white;}"));
        frame_raw_box->setFrameShape(QFrame::Shape::StyledPanel);
        frame_raw_box->setFrameShadow(QFrame::Shadow::Raised);
        label_raw = new QLabel(frame_raw_box);
        label_raw->setObjectName("label_raw");
        label_raw->setGeometry(QRect(8, 8, 253, 143));
        label_raw->setLayoutDirection(Qt::LayoutDirection::LeftToRight);
        label_raw->setAutoFillBackground(false);
        label_raw->setStyleSheet(QString::fromUtf8(""));
        label_raw->setPixmap(QPixmap(QString::fromUtf8(":/icon/bg2.jpg")));
        label_raw->setScaledContents(false);
        label_raw->setAlignment(Qt::AlignmentFlag::AlignCenter);
        label_raw->setMargin(0);
        MainWindow->setCentralWidget(centralwidget);

        retranslateUi(MainWindow);

        QMetaObject::connectSlotsByName(MainWindow);
    } // setupUi

    void retranslateUi(QMainWindow *MainWindow)
    {
        MainWindow->setWindowTitle(QCoreApplication::translate("MainWindow", "yolov5\347\233\256\346\240\207\346\243\200\346\265\213\345\217\257\350\247\206\345\214\226\346\243\200\346\265\213\347\263\273\347\273\237", nullptr));
#if QT_CONFIG(tooltip)
        pushButton_stop->setToolTip(QCoreApplication::translate("MainWindow", "\345\201\234\346\255\242\346\243\200\346\265\213", nullptr));
#endif // QT_CONFIG(tooltip)
        pushButton_stop->setText(QString());
#if QT_CONFIG(tooltip)
        pushButton_bofang->setToolTip(QCoreApplication::translate("MainWindow", "\346\232\202\345\201\234/\345\274\200\345\220\257\346\243\200\346\265\213", nullptr));
#endif // QT_CONFIG(tooltip)
        pushButton_bofang->setText(QString());
        label_title->setText(QCoreApplication::translate("MainWindow", "FlowRISC-npu yolov5 \347\233\256\346\240\207\346\243\200\346\265\213\347\263\273\347\273\237", nullptr));
        manageBtn->setText(QCoreApplication::translate("MainWindow", "\347\224\250\346\210\267\347\256\241\347\220\206", nullptr));
        showLabel->setText(QString());
#if QT_CONFIG(tooltip)
        btnSelectWeight->setToolTip(QCoreApplication::translate("MainWindow", "\351\200\211\346\213\251\346\243\200\346\265\213\347\232\204\346\235\203\351\207\215", nullptr));
#endif // QT_CONFIG(tooltip)
        btnSelectWeight->setText(QString());
        label->setText(QCoreApplication::translate("MainWindow", "\351\200\211\346\213\251\346\235\203\351\207\215", nullptr));
#if QT_CONFIG(tooltip)
        btnSelectInstruction->setToolTip(QCoreApplication::translate("MainWindow", "\351\200\211\346\213\251\346\243\200\346\265\213\347\232\204\345\233\276\347\211\207", nullptr));
#endif // QT_CONFIG(tooltip)
        btnSelectInstruction->setText(QString());
        label_4->setText(QCoreApplication::translate("MainWindow", "\345\212\240\350\275\275\346\214\207\344\273\244", nullptr));
#if QT_CONFIG(tooltip)
        enCamBt->setToolTip(QCoreApplication::translate("MainWindow", "\345\274\200\345\220\257/\345\205\263\351\227\255\346\221\204\345\203\217\345\244\264", nullptr));
#endif // QT_CONFIG(tooltip)
        enCamBt->setText(QString());
        label_8->setText(QCoreApplication::translate("MainWindow", "\345\274\200\345\220\257/\345\205\263\351\227\255\346\221\204\345\203\217\345\244\264", nullptr));
        groupBox->setTitle(QCoreApplication::translate("MainWindow", " conf ", nullptr));
        groupBox_2->setTitle(QCoreApplication::translate("MainWindow", " IOU ", nullptr));
#if QT_CONFIG(tooltip)
        checkBox_isSave->setToolTip(QCoreApplication::translate("MainWindow", "\351\273\230\350\256\244\344\277\235\345\255\230\345\234\250\345\275\223\345\211\215\347\233\256\345\275\225runs\346\226\207\344\273\266\345\244\271", nullptr));
#endif // QT_CONFIG(tooltip)
        checkBox_isSave->setText(QString());
#if QT_CONFIG(tooltip)
        label_isSava->setToolTip(QCoreApplication::translate("MainWindow", "\351\273\230\350\256\244\344\277\235\345\255\230\345\234\250\345\275\223\345\211\215\347\233\256\345\275\225runs\346\226\207\344\273\266\345\244\271", nullptr));
#endif // QT_CONFIG(tooltip)
        label_isSava->setText(QCoreApplication::translate("MainWindow", "\346\230\257\345\220\246\344\277\235\345\255\230\347\273\223\346\236\234\357\274\232", nullptr));
        Button_logo->setText(QString());
        label_2->setText(QCoreApplication::translate("MainWindow", "FlowRISC", nullptr));
        label_detect_num->setText(QCoreApplication::translate("MainWindow", "0", nullptr));
        label_speed_3->setText(QCoreApplication::translate("MainWindow", "\346\243\200\346\265\213\345\210\260\347\232\204\347\233\256\346\240\207\346\225\260\357\274\232", nullptr));
        label_speed->setText(QCoreApplication::translate("MainWindow", "00.00", nullptr));
        label_speed_4->setText(QCoreApplication::translate("MainWindow", "\346\243\200\346\265\213\347\224\250\346\227\266(ms)\357\274\232", nullptr));
#if QT_CONFIG(tooltip)
        result_info->setToolTip(QCoreApplication::translate("MainWindow", "\346\243\200\346\265\213\347\232\204\347\273\223\346\236\234\345\261\225\347\244\272\347\252\227\345\217\243", nullptr));
#endif // QT_CONFIG(tooltip)
        result_info->setPlaceholderText(QString());
        label_raw->setText(QString());
    } // retranslateUi

};

namespace Ui {
    class MainWindow: public Ui_MainWindow {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_MAINWINDOW_H
