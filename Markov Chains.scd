s.boot;

/*
this code represents the utilization of a Markov Chain to create melodies
this algorithm plays a C-E-G-B (Cmaj7) chord melody using Markov Chains
*/

//create a synth
(
(
SynthDef(\foo,{|out = 0, freq = 440|
	var sig, env, wobble;
	env = EnvGen.ar(Env.perc(0.1,0.4,0.14),doneAction:2);
	wobble = SinOsc.kr(0.1).range(0.3,0.9);
	sig = RLPF.ar(SinOsc.ar(freq) * wobble, freq * 5) * env;
	sig = Out.ar(0, sig ! 2);
}
).add;
)

(

var matrix;
var n = 4.rand;

matrix = [

[0.6,0.2,0.1,0.2],

[0.0,0.5,0.5,0.0],

[0.3,0.4,0.1,0.2],

[0.4,0.2,0.1,0.3]

];

{
	16.do{

		Synth(\foo,[\freq,[60,64,67,70].at(n).midicps]);
		n = [0,1,2,3].wchoose(matrix[n]);
		[0.5,0.25].at(2.rand).wait;
	};
}.fork;

)
)