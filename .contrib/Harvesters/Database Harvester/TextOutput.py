"""Write UTF-8 reports and coordinate competing updates to existing Raw files."""

import os
from collections.abc import Iterator
from contextlib import contextmanager
from io import StringIO
from pathlib import Path
from typing import BinaryIO

if os.name == "nt":
    import msvcrt
else:
    import fcntl


UTF8_BOM = b"\xef\xbb\xbf"


def normalize_newlines(text: str) -> str:
    """Convert input line endings to LF before applying the target file's style."""
    return text.replace("\r\n", "\n").replace("\r", "\n")


def normalize_text(text: str) -> str:
    """Use LF and ensure nonempty generated output ends with LF."""
    text = normalize_newlines(text)
    if text and not text.endswith("\n"):
        text += "\n"
    return text


def _detect_newline(data: bytes) -> str:
    """Use the first line ending for new rows, defaulting to LF for single lines."""
    for index, byte in enumerate(data):
        if byte == 0x0D:
            if index + 1 < len(data) and data[index + 1] == 0x0A:
                return "\r\n"
            return "\r"
        if byte == 0x0A:
            return "\n"
    return "\n"


def _read_existing(path: Path) -> bytes:
    """Read the input snapshot without holding a lock while the caller processes it."""
    with path.open("rb") as source:
        try:
            return source.read()
        except PermissionError as error:
            # A Windows byte lock can also block a read. Leave open failures
            # such as a missing file or denied access to the caller.
            if os.name != "nt":
                raise
            raise RuntimeError(f"Cannot read {path} during an update. Please retry.") from error


@contextmanager
def _exclusive_write(file: BinaryIO) -> Iterator[None]:
    """Reject overlapping writers and keep the lock until buffered writes reach the OS."""
    # Lock the open file so aliases of the same Raw path share one lock. On
    # Windows every writer reserves byte zero, even when the file is empty.
    try:
        if os.name == "nt":
            file.seek(0)
            msvcrt.locking(file.fileno(), msvcrt.LK_NBLCK, 1)
        else:
            fcntl.flock(file, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except (BlockingIOError, PermissionError) as error:
        raise RuntimeError(f"{file.name} is being updated. Please retry.") from error

    try:
        yield
    finally:
        file.flush()
        if os.name == "nt":
            # The CRT unlocks from the current offset. Return to the locked byte.
            file.seek(0)
            msvcrt.locking(file.fileno(), msvcrt.LK_UNLCK, 1)
        else:
            fcntl.flock(file, fcntl.LOCK_UN)


def _write_update(path: Path, original: bytes, data: bytes, *, append: bool) -> None:
    """Commit an r+ edit only if the file still contains the bytes the caller read."""
    # An update can depend on rows read before another writer saved the same build.
    # Check and write on one handle so reopening the path cannot target a new file.
    try:
        file = path.open("r+b")
    except FileNotFoundError as error:
        raise FileNotFoundError(f"{path} was removed during the update. Please retry.") from error

    # Lock before comparing so two writers cannot both accept the same snapshot.
    with file, _exclusive_write(file):
        if file.read() != original:
            raise RuntimeError(f"{path} changed during the update. Please retry.")
        if append:
            # The comparison left the handle at EOF. Keep the original bytes intact.
            file.write(data)
        else:
            file.seek(0)
            file.write(data)
            file.truncate()


@contextmanager
def text_output(
    path: str | Path,
    mode: str = "w",
    *,
    preserve_existing_format: bool = False,
) -> Iterator[StringIO]:
    """Write generated output, or update existing data in its current format.

    Canonical output uses UTF-8 without a BOM and LF. Set
    ``preserve_existing_format`` for Raw/Builds data updates to retain the
    existing file's BOM and newline style. Appends, including r+ writes at EOF,
    leave the original bytes intact even when the file has mixed line endings.
    Read/update and append modes require that explicit preservation policy.
    An r+ write fails if its input changed or disappeared. A plain append
    can create a missing file and keeps data another writer has already saved.
    Both modes report a retry if another cooperating writer holds the lock.
    """
    path = Path(path)
    if mode not in ("w", "r+", "a"):
        raise ValueError(f"Unsupported output mode: {mode}")
    if mode in ("r+", "a") and not preserve_existing_format:
        raise ValueError("Read/update and append modes must preserve existing format")

    # Read r+ inputs directly so a missing file fails before yielding the buffer.
    has_existing_format = preserve_existing_format and (mode == "r+" or path.exists())
    original = _read_existing(path) if has_existing_format else b""
    has_bom = False
    newline = "\n"
    text = ""
    if has_existing_format:
        has_bom = original.startswith(UTF8_BOM)
        content = original[len(UTF8_BOM) :] if has_bom else original
        text = normalize_newlines(content.decode("utf-8"))
        newline = _detect_newline(content)
        if mode == "w":
            text = ""

    with StringIO(text) as buffer:
        if mode == "a":
            buffer.seek(0, 2)
        yield buffer
        output_text = buffer.getvalue()

    append = False
    if mode in ("a", "r+"):
        # create_raw_file reads through EOF in r+ mode before adding new builds.
        # Only a genuine edit to the old text needs a full rewrite.
        if output_text == text:
            return
        append = output_text.startswith(text)
        if append:
            output_text = output_text[len(text) :]
        elif mode == "a":
            raise ValueError("Append mode cannot rewrite existing text")

    if has_existing_format:
        output_text = normalize_newlines(output_text).replace("\n", newline)
        data = (UTF8_BOM if has_bom and not append else b"") + output_text.encode("utf-8")
    else:
        data = normalize_text(output_text).encode("utf-8")

    if mode == "r+":
        _write_update(path, original, data, append=append)
    elif mode == "a":
        # Append to the current file even if another writer created it meanwhile.
        with path.open("ab") as output, _exclusive_write(output):
            output.seek(0, os.SEEK_END)
            output.write(data)
    else:
        path.write_bytes(data)
