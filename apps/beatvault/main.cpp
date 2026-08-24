#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QtQuickControls2/QQuickStyle>

#include <beatvault/ui/QmlModels.h>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setApplicationName("BeatVault");
    app.setApplicationVersion("2.0.0");
    app.setOrganizationName("BeatVault");

    QQuickStyle::setStyle("Basic");

    // Register C++ models with QML engine
    beatvault::ui::registerQmlTypes();

    QQmlApplicationEngine engine;

    const QUrl url(QStringLiteral("qrc:/BeatVault/qml/App.qml"));
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        [](const QUrl &objUrl) {
            qWarning() << "Failed to create QML object:" << objUrl;
        },
        Qt::QueuedConnection
    );

    engine.load(url);

    if (engine.rootObjects().isEmpty()) {
        qWarning() << "No root objects created";
        return -1;
    }

    return app.exec();
}
