import React from 'react';
import {AbsoluteFill, Freeze, OffthreadVideo, Sequence} from 'remotion';

const FPS = 30;
const f = (seconds: number) => Math.round(seconds * FPS);
const videoStyle: React.CSSProperties = {position: 'absolute', inset: 0, width: 1920, height: 1080, objectFit: 'fill'};
export type Rect = {x: number; y: number; width: number; height: number; radius?: number; blur?: number};

export const FrostedMask: React.FC<{src: string; trimBefore: number; playbackRate: number; rect: Rect}> = ({src, trimBefore, playbackRate, rect}) => (
  <div style={{position: 'absolute', left: rect.x, top: rect.y, width: rect.width, height: rect.height, overflow: 'hidden', borderRadius: rect.radius ?? 10}}>
    <OffthreadVideo src={src} muted trimBefore={trimBefore} playbackRate={playbackRate} style={{...videoStyle, left: -rect.x, top: -rect.y, filter: `blur(${rect.blur ?? 18}px)`}} />
    <div style={{position: 'absolute', inset: 0, background: 'rgba(130,138,150,.16)'}} />
  </div>
);

const VideoLayer: React.FC<{src: string; trimBefore: number; playbackRate: number; zoom?: number; children?: React.ReactNode}> = ({src, trimBefore, playbackRate, zoom = 1, children}) => (
  <AbsoluteFill style={{overflow: 'hidden'}}>
    <AbsoluteFill style={{transform: `scale(${zoom})`, transformOrigin: '50% 50%'}}>
      <OffthreadVideo src={src} muted trimBefore={trimBefore} playbackRate={playbackRate} style={videoStyle} />
      {children}
    </AbsoluteFill>
  </AbsoluteFill>
);

export const Clip: React.FC<{from: number; duration: number; src: string; sourceStart: number; sourceEnd: number; zoom?: number; children?: React.ReactNode}> = ({from, duration, src, sourceStart, sourceEnd, zoom, children}) => {
  const playbackRate = (sourceEnd - sourceStart) / (duration / FPS);
  return <Sequence from={from} durationInFrames={duration}><VideoLayer src={src} trimBefore={f(sourceStart)} playbackRate={playbackRate} zoom={zoom}>{children}</VideoLayer></Sequence>;
};

export const Hold: React.FC<{from: number; duration: number; src: string; sourceTime: number; zoom?: number}> = ({from, duration, src, sourceTime, zoom}) => (
  <Sequence from={from} durationInFrames={duration}><Freeze frame={f(sourceTime)}><VideoLayer src={src} trimBefore={0} playbackRate={1} zoom={zoom} /></Freeze></Sequence>
);

export const Caption: React.FC<{text: string}> = ({text}) => (
  <AbsoluteFill style={{justifyContent: 'flex-end', alignItems: 'center', pointerEvents: 'none'}}>
    <div style={{marginBottom: 54, maxWidth: 1480, padding: '11px 24px 13px', borderRadius: 14, background: 'rgba(0,0,0,.72)', color: '#fff', fontFamily: 'PingFang SC, sans-serif', fontSize: 42, textAlign: 'center'}}>{text}</div>
  </AbsoluteFill>
);

export const ChapterTag: React.FC<{text: string}> = ({text}) => (
  <div style={{position: 'absolute', left: 46, top: 42, padding: '13px 20px 14px', borderRadius: 14, background: 'rgba(15,19,26,.84)', border: '1px solid rgba(89,165,255,.6)', color: '#fff', fontFamily: 'PingFang SC, sans-serif', fontSize: 27}}>{text}</div>
);
