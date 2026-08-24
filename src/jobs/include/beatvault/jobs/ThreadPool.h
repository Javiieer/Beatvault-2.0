#pragma once

#include "beatvault/jobs/JobQueue.h"

#include <atomic>
#include <memory>
#include <thread>
#include <vector>

namespace beatvault::jobs {

class ThreadPool {
public:
    explicit ThreadPool(std::size_t workerCount = std::thread::hardware_concurrency()) {
        const auto count = workerCount == 0 ? 1U : workerCount;
        m_workers.reserve(count);
        for (std::size_t index = 0; index < count; ++index) {
            m_workers.emplace_back([this] {
                while (!m_stopping.load()) {
                    auto job = m_queue.waitDequeue();
                    if (!job) {
                        continue;
                    }
                    job->execute();
                }
            });
        }
    }

    ~ThreadPool() {
        shutdown();
    }

    void submit(std::shared_ptr<IJob> job) {
        m_queue.enqueue(std::move(job));
    }

    void shutdown() {
        bool expected = false;
        if (!m_stopping.compare_exchange_strong(expected, true)) {
            return;
        }

        for (std::size_t index = 0; index < m_workers.size(); ++index) {
            m_queue.enqueue(std::shared_ptr<IJob> {});
        }

        for (auto& worker : m_workers) {
            if (worker.joinable()) {
                worker.join();
            }
        }
        m_workers.clear();
    }

private:
    std::atomic<bool> m_stopping {false};
    JobQueue m_queue;
    std::vector<std::thread> m_workers;
};

} // namespace beatvault::jobs
