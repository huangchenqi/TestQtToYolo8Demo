#include "mainwindow.h"
#include "ui_mainwindow.h"
#include <QMessageBox>
MainWindow::MainWindow(QWidget *parent)
    : QMainWindow(parent)
    , ui(new Ui::MainWindow)
{
    ui->setupUi(this);
}

MainWindow::~MainWindow()
{
    delete ui;
}


void MainWindow::on_pushButton_2_clicked()
{
    QString fileName = QFileDialog::getOpenFileName(this,tr("选择图片"),"",tr("Image files(*.png *.jpg *.bmp)"));

    if(!fileName.isEmpty()){
        QImage image(fileName);
        if(!image.isNull()){
            QPixmap pixmap = QPixmap::fromImage(image);
            QLabel *label = findChild<QLabel*>("label");
            label->setPixmap(pixmap.scaled(label->size(),Qt::KeepAspectRatio));

        }else{
            QMessageBox::warning(this,tr("错误"),tr("无法加载图片"));
        }
    }
}

