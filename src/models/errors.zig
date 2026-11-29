pub const DiscoverRepositoryErrors = error{
    OpenDirError,
    NotAGitRepository,
    OutOfMemory,
    DirError,
};

pub const OpenObjectError = error{
    AmbigousName,
    FileNotFound,
};

pub const ZGitError = error{
    IncorrectParameters,
    InvalidObject,
    OpenRepositoryError,
    OpenDirError,
    NotAGitRepository,
    AmbigousName,
    FileNotFound,
};
