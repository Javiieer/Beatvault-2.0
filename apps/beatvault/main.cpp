#include "beatvault/core/Common.h"
#include "beatvault/core/Logging.h"

#include <QCoreApplication>
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QUrl>

#include <filesystem>

int main(int argc, char* argv[]) {
    QGuiApplication app(argc, argv);
    QCoreApplication::setApplicationName(QString::fromUtf8(beatvault::core::kApplicationName.data()));

    const auto logPath = std::filesystem::current_path() / "beatvault.log";
    auto& logger = beatvault::core::Logger::instance();
    logger.initialize(logPath);
    logger.log(beatvault::core::LogLevel::Info, "app", "Starting BeatVault 2.0");

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        [](const QUrl& url) {
            beatvault::core::Logger::instance().log(
                beatvault::core::LogLevel::Critical,
                "ui",
                std::string("Failed to load QML root object from ") + url.toString().toStdString());
            QCoreApplication::exit(EXIT_FAILURE);
        },
        Qt::QueuedConnection);

    engine.load(QUrl(QStringLiteral("qrc:/App.qml")));
    if (engine.rootObjects().isEmpty()) {
        return EXIT_FAILURE;
    }

    const int exitCode = app.exec();
    logger.log(beatvault::core::LogLevel::Info, "app", "BeatVault 2.0 shutting down");
    logger.shutdown();
    return exitCode;
}
