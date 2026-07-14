import React from 'react';
import {Composition} from 'remotion';
import {TutorialVideo} from './TutorialVideo';

export const Root: React.FC = () => (
  <Composition id="TutorialVideo" component={TutorialVideo} durationInFrames={2700} fps={30} width={1920} height={1080} />
);
