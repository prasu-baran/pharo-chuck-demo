Class {
	#name : 'ChuckVM',
	#superclass : 'Object',
	#category : 'ChuckPharo',
	#package : 'ChuckPharo'
}

{ #category : 'running' }
ChuckVM >> playFrequency: freq [

	| code |
	code := 'SinOsc s => dac;
', freq printString, ' => s.freq;
2::second => now;
'.

	self run: code.
]

{ #category : 'running' }
ChuckVM >> playNote: freq duration: seconds [

	| code |
	code := 'SinOsc s => dac;
', freq printString, ' => s.freq;
', seconds printString, '::second => now;
'.

	self run: code.
]

{ #category : 'running' }
ChuckVM >> run: chuckCode [

	| file path command |

	file := FileSystem workingDirectory / 'temp.ck'.

	file writeStreamDo: [:stream |
		stream nextPutAll: chuckCode.
	].

	path := file pathString copyReplaceAll: '\' with: '/'.

	command := '"C:\Program Files\ChucK\chuck.exe" ', path.

	Transcript show: command; cr.

	LibC system: command.
]
