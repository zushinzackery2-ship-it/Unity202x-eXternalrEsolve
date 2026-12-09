#include <er2/unity2/dumpsdk/offline/PeImage.h>

#include <algorithm>
#include <stdexcept>

namespace er2
{

void PeImage::RestrictToCapturedRanges(const std::span<const PeMemoryRange> ranges)
{
    if (!memoryLoaded_)
    {
        throw std::logic_error("captured ranges require a memory-loaded PE image");
    }
    std::uint64_t previousEnd = 0;
    for (const auto& range : ranges)
    {
        const auto end = static_cast<std::uint64_t>(range.rva) + range.size;
        if (range.size == 0 || range.rva < previousEnd || end > Size())
        {
            throw std::out_of_range("captured PE ranges are unsorted, overlapping or outside the image");
        }
        previousEnd = end;
    }

    std::vector<PeSectionHeader> capturedSections;
    for (const auto& section : sections_)
    {
        const auto sectionEnd = static_cast<std::uint64_t>(section.virtualAddress) + section.Span();
        for (const auto& range : ranges)
        {
            const auto begin = (std::max)(section.virtualAddress, range.rva);
            const auto end = (std::min)(sectionEnd, static_cast<std::uint64_t>(range.rva) + range.size);
            if (begin >= end)
            {
                continue;
            }
            auto captured = section;
            captured.virtualAddress = begin;
            captured.virtualSize = static_cast<std::uint32_t>(end - begin);
            captured.pointerToRawData = begin;
            captured.sizeOfRawData = captured.virtualSize;
            capturedSections.push_back(captured);
        }
    }
    sections_ = std::move(capturedSections);
}

} // namespace er2
