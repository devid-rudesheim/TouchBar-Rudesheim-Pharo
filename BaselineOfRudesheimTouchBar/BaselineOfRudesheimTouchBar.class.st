Class {
	#name : 'BaselineOfRudesheimTouchBar',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfRudesheimTouchBar',
	#package : 'BaselineOfRudesheimTouchBar'
}

{ #category : 'baselines' }
BaselineOfRudesheimTouchBar >> baseline: spec [
	<baseline>

	spec
		for:	#common
		do:
		[
			spec
				baseline:	'RudesheimKernel'
				with:
				[
					spec
						repository:	'github://devid-rudesheim/Kernel-Rudesheim-Pharo:develop'.
				];
				baseline:	'RudesheimObjectiveC'
				with:
				[
					spec
						repository:	'github://devid-rudesheim/Objective-C-Rudesheim-Pharo:develop'.
				];
				package:	'Rudesheim-TouchBar-Private'
				with:
				[
					spec
						requires:	#( 'RudesheimKernel' 'RudesheimObjectiveC' ).
				];
				package:	'Rudesheim-TouchBar'
				with:
				[
					spec
						requires:	#( 'Rudesheim-TouchBar-Private' ).
				];
				package:	'Rudesheim-TouchBar-Private-Tests'
				with:
				[
					spec
						requires:	#( 'Rudesheim-TouchBar' ).
				];
				group:	#core
				with:	#( 'Rudesheim-TouchBar-Private' 'Rudesheim-TouchBar' );
				group:	#tests
				with:	#( 'Rudesheim-TouchBar-Private-Tests' );
				group:	#default
				with:	#( #core ).
		].
]
