#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QLocale>
#include <QTranslator>
#include <QDebug>
#include <QDirIterator>

void dumpResources()
{
    qDebug() << "Listing QRC resource tree:";
    QDirIterator it(":", QDirIterator::Subdirectories);  // 注意 ":" 就是 qrc:/ 的根
    while (it.hasNext()) {
        qDebug() << it.next();
    }
}

int main(int argc, char** argv)
{
    QGuiApplication app(argc, argv);
    QQmlApplicationEngine engine;

    qDebug() << "Qt Version:" << QT_VERSION_STR;
    dumpResources();

    QTranslator translator;
    auto languages = QLocale::system().uiLanguages();
    for (const auto& locale : languages) {
        auto baseName = "WrapUp_" + QLocale(locale).name();
        if (translator.load(":/i18n/" + baseName)) {
            app.installTranslator(&translator);
            break;
        }
    }

    // const QUrl url(u"qrc:/qml/main.qml"_qs);
    const QUrl url(u"qrc:/com/cppmore/wrapup/qml/main.qml"_qs);
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreated,
                     &app, [url](QObject* obj, const QUrl& objUrl) {
                        if (!obj && url == objUrl)
                            QCoreApplication::exit(-1);
                    }, Qt::QueuedConnection);
    engine.load(url);

    return app.exec();
}