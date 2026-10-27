# Muse Code hooks + Muse Spark check-writer for Torpor (work in progress)

The goal: Muse Code hooks driving the Torpor engine, and Muse Spark writing the checks that stop "Done" while something the user said works is broken. This is work in progress.

## What is sent to Meta (planned)

Planned, not built. The check-writer would send two things to Muse Spark through the Meta Model API (planned model id `muse-spark-1.3`). The first is the words the user typed. The second is a capped excerpt of the project, taken only from allowlisted files and redacted before it is sent. It would run in the background after a prompt in Muse Code, or when the user runs `torpor-muse suggest` by hand.

The Torpor engine sends nothing to Meta. Its own README (Privacy section) says it makes no AI model calls and uploads nothing of the project. The same section says its only download is `torpor runner install`, which runs after the user confirms.

Muse's model can read Torpor's stored checks; the engine refuses only changes to its store.

## License

MIT OR Apache-2.0, the same as Torpor.
