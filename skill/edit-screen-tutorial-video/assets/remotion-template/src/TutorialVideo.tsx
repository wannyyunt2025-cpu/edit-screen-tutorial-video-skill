import React from 'react';
import {AbsoluteFill, Audio, Sequence, staticFile} from 'remotion';
import {Caption, ChapterTag, Clip, FrostedMask, Hold} from './components';

const FPS = 30;
const f = (seconds: number) => Math.round(seconds * FPS);

export const TutorialVideo: React.FC = () => {
  const screen = staticFile('screen.mp4');
  return (
    <AbsoluteFill style={{backgroundColor: '#070a0f'}}>
      <Audio src={staticFile('narration.m4a')} />
      <Clip from={0} duration={f(8)} src={screen} sourceStart={0} sourceEnd={5} zoom={1.08}>
        <FrostedMask src={screen} trimBefore={0} playbackRate={5 / 8} rect={{x: 1420, y: 80, width: 320, height: 56}} />
      </Clip>
      <Hold from={f(8)} duration={f(4)} src={screen} sourceTime={5} zoom={1.08} />
      <Sequence from={0} durationInFrames={f(12)}>
        <ChapterTag text="Account Settings  账户设置" />
      </Sequence>
      <Sequence from={0} durationInFrames={f(4)}>
        <Caption text="把修正后的字幕放在这里" />
      </Sequence>
    </AbsoluteFill>
  );
};
