#!/bin/sh

ffmpeg -i $1.mp3 -af "silenceremove=start_periods=1:start_threshold=-30dB:detection=peak,areverse,silenceremove=start_periods=1:start_threshold=-60dB:detection=peak,areverse" $1trim.mp3
