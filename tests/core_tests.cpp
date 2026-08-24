#include "beatvault/analysis/AnalysisConfidence.h"
#include "beatvault/core/Error.h"
#include "beatvault/core/Logging.h"
#include "beatvault/core/Types.h"
#include "beatvault/jobs/ThreadPool.h"

#include <atomic>
#include <chrono>
#include <condition_variable>
#include <cstdio>
#include <cstdlib>
#include <filesystem>
#include <fstream>
#include <memory>
#include <mutex>
#include <string>

namespace {

int require(bool condition, const char* message) {
    if (!condition) {
        return std::fprintf(stderr, "%s\n", message), EXIT_FAILURE;
    }
    return EXIT_SUCCESS;
}

class TestJob final : public beatvault::jobs::IJob {
public:
    explicit TestJob(std::atomic<bool>& executed, std::condition_variable& condition)
        : m_executed(executed)
        , m_condition(condition) {
    }

    [[nodiscard]] std::string id() const override { return "test-job"; }
    [[nodiscard]] std::string name() const override { return "ThreadPool Test Job"; }
    [[nodiscard]] beatvault::jobs::JobPriority priority() const override { return beatvault::jobs::JobPriority::Normal; }
    [[nodiscard]] beatvault::jobs::JobState state() const override { return beatvault::jobs::JobState::Completed; }
    [[nodiscard]] std::optional<beatvault::core::Error> lastError() const override { return std::nullopt; }

    void execute() override {
        m_executed.store(true);
        m_condition.notify_all();
    }

    void cancel() override {}

private:
    std::atomic<bool>& m_executed;
    std::condition_variable& m_condition;
};

} // namespace

int main() {
    namespace fs = std::filesystem;

    const auto tempLog = fs::temp_directory_path() / "beatvault_core_tests.log";
    beatvault::core::Logger::instance().initialize(tempLog);
    beatvault::core::Logger::instance().log(beatvault::core::LogLevel::Info, "test", "logger smoke test");
    beatvault::core::Logger::instance().shutdown();

    std::ifstream logStream(tempLog);
    const std::string logContents((std::istreambuf_iterator<char>(logStream)), std::istreambuf_iterator<char>());
    if (const int code = require(logContents.find("logger smoke test") != std::string::npos, "Expected log message to be written")) {
        return code;
    }

    const beatvault::core::Error error(
        beatvault::core::ErrorCode::ConfigurationError,
        {.module = "test", .file = __FILE__, .operation = "main", .message = "configuration failed", .timestamp = {}});
    if (const int code = require(error.hasError(), "Expected structured error to report failure state")) {
        return code;
    }
    if (const int code = require(error.toString().find("ConfigurationError") != std::string::npos, "Expected error string to contain error code")) {
        return code;
    }

    beatvault::core::MusicalKey key {.root = beatvault::core::KeyRoot::A, .scale = beatvault::core::Scale::Minor, .confidence = 0.95, .rawKey = "Am"};
    if (const int code = require(key.camelot() == "8A", "Expected Camelot mapping for A minor")) {
        return code;
    }

    const beatvault::analysis::AnalysisConfidence confidence {.bpmConfidence = 1.0, .keyConfidence = 0.8, .beatConfidence = 0.9, .beatgridConfidence = 0.7, .fingerprintConfidence = 0.6};
    if (const int code = require(confidence.overall() > 0.79 && confidence.overall() < 0.81, "Expected average confidence calculation")) {
        return code;
    }

    std::atomic<bool> executed {false};
    std::mutex mutex;
    std::condition_variable condition;
    beatvault::jobs::ThreadPool pool(1);
    pool.submit(std::make_shared<TestJob>(executed, condition));
    {
        std::unique_lock lock(mutex);
        const auto completed = condition.wait_for(lock, std::chrono::seconds(2), [&executed] { return executed.load(); });
        if (const int code = require(completed, "Expected thread pool to execute submitted job")) {
            return code;
        }
    }
    pool.shutdown();

    fs::remove(tempLog);
    return EXIT_SUCCESS;
}
