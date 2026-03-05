function Normalize-Task {
    param ($TaskRecord)
    [pscustomobject]@{
        Id               = [int]$TaskRecord.Id
        Title            = [string]$TaskRecord.Title
        Topic            = [string]$TaskRecord.Topic
        Difficulty       = [int]$TaskRecord.Difficulty
        Task             = [string]$TaskRecord.Task
        Hint             = [string]$TaskRecord.Hint
        OutputExample    = [string]$TaskRecord.OutputExample
        EstimatedTimeMin = [int]$TaskRecord.EstimatedTimeMin
        Author           = [string]$TaskRecord.Author
    }
}
