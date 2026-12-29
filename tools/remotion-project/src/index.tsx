import React from 'react';
import {registerRoot, Composition, AbsoluteFill} from 'remotion';
import {TransitionSeries, linearTiming} from '@remotion/transitions';
import {fade} from '@remotion/transitions/fade';
const C: React.FC<{c: string}> = ({c}) => <AbsoluteFill style={{background: c}} />;
const Demo: React.FC = () => (
  <TransitionSeries>
    <TransitionSeries.Sequence durationInFrames={30}><C c="#123" /></TransitionSeries.Sequence>
    <TransitionSeries.Transition presentation={fade()} timing={linearTiming({durationInFrames: 10})} />
    <TransitionSeries.Sequence durationInFrames={30}><C c="#e85" /></TransitionSeries.Sequence>
  </TransitionSeries>
);
registerRoot(() => <Composition id="Demo" component={Demo} durationInFrames={50} fps={30} width={640} height={360} />);
