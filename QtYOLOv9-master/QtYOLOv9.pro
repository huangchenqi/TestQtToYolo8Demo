TARGET = QtYOLOv9
TEMPLATE = app
QT += core gui widgets
greaterThan(QT_MAJOR_VERSION, 4): QT += widgets
CONFIG += c++17
# ビルド結果はbinディレクトリに出力されます
DESTDIR = $$PWD/bin
# 実行ファイルと同じ場所にモデルファイル（yolov9.onnx）をコピーしておきます

#INCLUDEPATH += $$PWD/src  LIBS += -lonnxruntime
INCLUDEPATH  += /usr/include/onnxruntime/onnxruntimefilelib/oinclude
                LIBS += -L/usr/include/onnxruntime/onnxruntimefilelib/lib  -lonnxruntime #/usr/lib -lonnxruntime  #或者你的onnxruntime安装路径中的include目录
SOURCES += \
	src/ImageView.cpp \
	src/MainWindow.cpp \
	src/YOLOv9Detector.cpp \
	src/main.cpp

FORMS += \
	src/MainWindow.ui

HEADERS += \
	src/ImageView.h \
	src/MainWindow.h \
	src/YOLOv9Detector.h
