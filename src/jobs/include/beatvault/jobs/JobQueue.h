#pragma once

#include "beatvault/jobs/IJob.h"

#include <condition_variable>
#include <memory>
#include <mutex>
#include <optional>
#include <queue>

namespace beatvault::jobs {

class JobQueue {
public:
    void enqueue(std::shared_ptr<IJob> job) {
        {
            std::scoped_lock lock(m_mutex);
            m_jobs.push(std::move(job));
        }
        m_condition.notify_one();
    }

    [[nodiscard]] std::optional<std::shared_ptr<IJob>> tryDequeue() {
        std::scoped_lock lock(m_mutex);
        if (m_jobs.empty()) {
            return std::nullopt;
        }

        auto job = m_jobs.front();
        m_jobs.pop();
        return job;
    }

    [[nodiscard]] std::shared_ptr<IJob> waitDequeue() {
        std::unique_lock lock(m_mutex);
        m_condition.wait(lock, [this] { return !m_jobs.empty(); });
        auto job = m_jobs.front();
        m_jobs.pop();
        return job;
    }

    [[nodiscard]] std::size_t size() const {
        std::scoped_lock lock(m_mutex);
        return m_jobs.size();
    }

private:
    mutable std::mutex m_mutex;
    std::condition_variable m_condition;
    std::queue<std::shared_ptr<IJob>> m_jobs;
};

} // namespace beatvault::jobs
