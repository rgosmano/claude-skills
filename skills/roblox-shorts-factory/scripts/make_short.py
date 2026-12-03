#!/usr/bin/env python3
"""Assemble a 1080x1920 short: crop gameplay, burn captions, mix voice over a ducked music bed.

Requires ffmpeg on PATH. If --srt isn't given and faster-whisper is installed, captions are
auto-generated from the voice track.
"""
import argparse, pathlib, subprocess, shutil, sys


def transcribe(voice: str, srt_path: str, words_per_line: int = 3) -> None:
    from faster_whisper import WhisperModel  # pip install faster-whisper
    model = WhisperModel("small", compute_type="int8")
    segments, _ = model.transcribe(voice, word_timestamps=True)
    words = [w for s in segments for w in (s.words or [])]

    def ts(t: float) -> str:
        h, m = int(t // 3600), int(t % 3600 // 60)
        s, ms = int(t % 60), int(round((t - int(t)) * 1000))
        return f"{h:02}:{m:02}:{s:02},{ms:03}"

    lines = []
    for i in range(0, len(words), words_per_line):
        chunk = words[i:i + words_per_line]
        text = " ".join(w.word.strip() for w in chunk).upper()
        lines.append(f"{len(lines)+1}\n{ts(chunk[0].start)} --> {ts(chunk[-1].end)}\n{text}\n")
    pathlib.Path(srt_path).write_text("\n".join(lines), encoding="utf-8")


def main() -> None:
    p = argparse.ArgumentParser()
    p.add_argument("--clip", required=True)
    p.add_argument("--voice", required=True)
    p.add_argument("--music", required=True)
    p.add_argument("--out", required=True)
    p.add_argument("--srt")
    p.add_argument("--crop-x", default="(in_w-1080)/2", help="horizontal crop offset expression")
    p.add_argument("--music-vol", type=float, default=0.35)
    a = p.parse_args()

    if not shutil.which("ffmpeg"):
        sys.exit("ffmpeg not found on PATH")
    srt = a.srt or str(pathlib.Path(a.out).with_suffix(".srt"))
    if not a.srt:
        transcribe(a.voice, srt)

    style = ("FontName=Arial Black,FontSize=18,PrimaryColour=&H00FFFFFF,OutlineColour=&H00000000,"
             "BorderStyle=1,Outline=4,Shadow=0,Alignment=2,MarginV=420")
    srt_escaped = srt.replace("\\", "/").replace(":", "\\:")
    fc = (
        f"[0:v]scale=-2:1920,crop=1080:1920:{a.crop_x}:0,"
        f"subtitles='{srt_escaped}':force_style='{style}'[v];"
        f"[1:a]asplit=2[vo1][vo2];"
        f"[2:a]volume={a.music_vol}[m];"
        f"[m][vo1]sidechaincompress=threshold=0.05:ratio=8:attack=20:release=300[md];"
        f"[md][vo2]amix=inputs=2:duration=first:normalize=0[a]"
    )
    cmd = ["ffmpeg", "-y", "-i", a.clip, "-i", a.voice, "-stream_loop", "-1", "-i", a.music,
           "-filter_complex", fc, "-map", "[v]", "-map", "[a]", "-shortest",
           "-c:v", "libx264", "-preset", "medium", "-crf", "20", "-r", "60",
           "-c:a", "aac", "-b:a", "192k", "-movflags", "+faststart", a.out]
    subprocess.run(cmd, check=True)
    print(f"wrote {a.out}")


if __name__ == "__main__":
    main()
